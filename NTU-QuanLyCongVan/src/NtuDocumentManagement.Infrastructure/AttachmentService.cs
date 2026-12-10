using System.IO.Compression;
using System.Security.Cryptography;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public class NoFileScanner : IFileScanner { public Task ScanAsync(string path, CancellationToken ct) => Task.CompletedTask; }
public class AttachmentService(AppDbContext db, DocumentService documents, IConfiguration config, IFileScanner scanner)
{
    public string Root => Path.GetFullPath(config["Storage:Root"] ?? Path.Combine(AppContext.BaseDirectory, "App_Data", "attachments"));
    public static readonly Dictionary<string, string> Types = new(StringComparer.OrdinalIgnoreCase) { [".pdf"] = "application/pdf", [".docx"] = "application/vnd.openxmlformats-officedocument.wordprocessingml.document", [".xlsx"] = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", [".jpg"] = "image/jpeg", [".jpeg"] = "image/jpeg", [".png"] = "image/png" };
    public static void ValidateFile(string path, string extension)
    {
        if (!Types.ContainsKey(extension)) throw new BusinessException("Chỉ chấp nhận PDF, DOCX, XLSX, JPG và PNG.");
        using var stream = File.OpenRead(path); Span<byte> bytes = stackalloc byte[8]; var length = stream.Read(bytes);
        var valid = extension.ToLowerInvariant() switch
        {
            ".pdf" => length >= 5 && bytes[..5].SequenceEqual("%PDF-"u8),
            ".png" => length == 8 && bytes.SequenceEqual(new byte[] { 137, 80, 78, 71, 13, 10, 26, 10 }),
            ".jpg" or ".jpeg" => length >= 3 && bytes[0] == 255 && bytes[1] == 216 && bytes[2] == 255,
            ".docx" or ".xlsx" => length >= 4 && bytes[..4].SequenceEqual(new byte[] { 80, 75, 3, 4 }),
            _ => false
        };
        if (!valid) throw new BusinessException("Chữ ký tệp không khớp định dạng.");
        if (extension is ".docx" or ".xlsx")
        {
            try
            {
                using var zip = new ZipArchive(stream, ZipArchiveMode.Read);
                if (zip.Entries.Count > 2000 || zip.Entries.Sum(e => e.Length) > 150 * 1024 * 1024 || zip.Entries.Any(e => e.FullName.Contains("..") || e.FullName.Contains("vbaProject", StringComparison.OrdinalIgnoreCase))) throw new BusinessException("Gói Office quá lớn hoặc chứa thành phần không cho phép.");
                if (zip.GetEntry("[Content_Types].xml") == null || zip.GetEntry(extension == ".docx" ? "word/document.xml" : "xl/workbook.xml") == null) throw new BusinessException("Tệp không phải tài liệu Office hợp lệ.");
            }
            catch (InvalidDataException) { throw new BusinessException("Gói Office bị hỏng."); }
        }
    }
    public async Task UploadAsync(Actor actor, Guid documentId, string rowVersion, Stream input, string originalName, Guid? workId, CancellationToken ct)
    {
        var d = await documents.Visible(actor).AsSplitQuery().Include(x => x.Attachments).Include(x => x.WorkItems).Include(x => x.Versions).SingleOrDefaultAsync(x => x.Id == documentId, ct) ?? throw new BusinessException("Hồ sơ không khả dụng.");
        DocumentService.CheckVersion(d, rowVersion);
        if (workId.HasValue)
        {
            DocumentService.Demand(actor, "Work.Process");
            if (!d.WorkItems.Any(w => w.Id == workId && w.AssigneeId == actor.Id && w.Status == WorkStatus.InProgress) || d.Status == DocumentStatus.Archived) throw new BusinessException("Chỉ tải tệp kết quả cho công việc đang xử lý của bạn.");
        }
        else
        {
            DocumentService.Demand(actor, $"{d.Direction}.Edit");
            if (d.Direction == DocumentDirection.Outgoing && d.CreatorId != actor.Id) throw new BusinessException("Chỉ người soạn được cập nhật tệp dự thảo.");
            if (d.Status is not (DocumentStatus.Draft or DocumentStatus.ChangesRequested or DocumentStatus.Rejected or DocumentStatus.Approved)) throw new BusinessException("Trạng thái hiện tại không cho phép thay tài liệu.");
        }
        var name = Path.GetFileName(originalName.Replace('\\', '/'));
        name = new string(name.Where(c => !char.IsControl(c)).ToArray());
        if (name.Length is < 1 or > 250) throw new BusinessException("Tên tệp không hợp lệ hoặc dài quá 250 ký tự.");
        var extension = Path.GetExtension(name).ToLowerInvariant();
        if (!Types.TryGetValue(extension, out var mime)) throw new BusinessException("Định dạng tệp không được phép.");
        Directory.CreateDirectory(Root); var storageName = Guid.NewGuid().ToString("N") + extension; var path = Path.Combine(Root, storageName);
        try
        {
            var max = config.GetValue<long>("Storage:MaxFileBytes", 20 * 1024 * 1024);
            long size = 0;
            await using (var output = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None, 81920, true))
            {
                var buffer = new byte[81920]; int read;
                while ((read = await input.ReadAsync(buffer, ct)) > 0) { size += read; if (size > max) throw new BusinessException($"Tệp vượt giới hạn {max / 1024 / 1024} MB."); await output.WriteAsync(buffer.AsMemory(0, read), ct); }
            }
            ValidateFile(path, extension); await scanner.ScanAsync(path, ct);
            string hash;
            await using (var hashStream = File.OpenRead(path)) hash = Convert.ToHexString(await SHA256.HashDataAsync(hashStream, ct));
            if (!workId.HasValue)
            {
                d.CurrentVersion++; d.ApprovedVersion = null; d.Status = DocumentStatus.Draft;
                d.Versions.Add(new DocumentVersion { Number = d.CurrentVersion, Subject = d.Subject, Content = d.Content, AuthorId = actor.Id });
            }
            db.Attachments.Add(new DocumentAttachment { DocumentId = d.Id, WorkItemId = workId, Version = d.CurrentVersion, OriginalName = name, StorageName = storageName, ContentType = mime, Size = size, Sha256 = hash, UploaderId = actor.Id, ScanStatus = scanner is NoFileScanner ? "Chưa quét mã độc" : "Đã kiểm tra bởi bộ quét cấu hình" });
            documents.Record(actor, d, "Tải phiên bản tệp", $"Phiên bản {d.CurrentVersion}");
            try { await db.SaveChangesAsync(ct); } catch (DbUpdateConcurrencyException) { throw new BusinessException("Hồ sơ đã thay đổi trong khi tải lên. Hãy tải lại trang."); }
        }
        catch { if (File.Exists(path)) File.Delete(path); throw; }
    }
    public async Task<(DocumentAttachment File, string Path)> ResolveAsync(Actor a, Guid id, CancellationToken ct)
    {
        DocumentService.Demand(a, "Documents.Download");
        var visible = documents.Visible(a).Select(d => d.Id);
        var file = await db.Attachments.AsNoTracking().SingleOrDefaultAsync(f => f.Id == id && visible.Contains(f.DocumentId), ct) ?? throw new BusinessException("Tệp không khả dụng.");
        if (Path.GetFileName(file.StorageName) != file.StorageName) throw new BusinessException("Tên lưu trữ không hợp lệ.");
        var path = Path.Combine(Root, file.StorageName);
        if (!File.Exists(path)) throw new BusinessException("Không tìm thấy tệp trong kho lưu trữ. Liên hệ quản trị viên.");
        await using var stream = File.OpenRead(path);
        if (Convert.ToHexString(await SHA256.HashDataAsync(stream, ct)) != file.Sha256) throw new BusinessException("Kiểm tra toàn vẹn tệp thất bại.");
        db.AuditLogs.Add(new AuditLog { ActorId = a.Id, Action = "Đọc tệp", EntityType = "Attachment", EntityId = id.ToString() }); await db.SaveChangesAsync(ct);
        return (file, path);
    }
}

