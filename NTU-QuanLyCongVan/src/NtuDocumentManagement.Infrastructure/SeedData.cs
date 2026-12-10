using System.Security.Claims;
using System.Security.Cryptography;
using System.Text;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public static class SeedData
{
    public static async Task InitializeAsync(AppDbContext db, UserManager<ApplicationUser> users, RoleManager<ApplicationRole> roles, IConfiguration config, CancellationToken ct = default)
    {
        await EnsureRolesAsync(roles);
        if (await db.Users.AnyAsync(ct))
        {
            // Repair only the explicitly labelled demo records from an earlier seed.
            // Real workflow completions always occur after assignment.
            var invalid=await db.WorkItems.Include(w=>w.Document).Where(w=>w.CompletedUtc.HasValue&&w.CompletedUtc<w.AssignedUtc&&w.Document.History.Any(h=>h.Action=="Khởi tạo dữ liệu minh họa")).ToListAsync(ct);
            foreach(var work in invalid){work.AssignedUtc=work.Document.CreatedUtc.AddHours(2);work.CompletedUtc=work.Document.CreatedUtc.AddHours(22);}
            if(invalid.Count>0){db.AuditLogs.Add(new(){ActorId="seed",Action="Hiệu chỉnh thời điểm dữ liệu giả lập",EntityType="Demo",Detail=$"{invalid.Count} công việc"});await db.SaveChangesAsync(ct);}
            return;
        }
        var password = config["Demo:Password"];
        if (string.IsNullOrWhiteSpace(password)) throw new InvalidOperationException("Demo:Password phải được cấu hình bằng biến môi trường hoặc user-secrets trước khi seed.");
        await using var transaction = await db.Database.BeginTransactionAsync(ct);
        await SeedAsync(db, users, password, config, ct);
        await transaction.CommitAsync(ct);
    }
    public static async Task EnsureRolesAsync(RoleManager<ApplicationRole> roles)
    {
        foreach (var name in Permissions.Roles)
        {
            var role = await roles.FindByNameAsync(name);
            if (role == null) { role = new ApplicationRole { Name = name }; Check(await roles.CreateAsync(role)); foreach (var permission in Permissions.ForRole(name)) Check(await roles.AddClaimAsync(role, new Claim("permission", permission))); }
        }
    }
    private static async Task SeedAsync(AppDbContext db, UserManager<ApplicationUser> users, string password, IConfiguration config, CancellationToken ct)
    {
        string[] departmentNames = ["Ban Giám hiệu", "Ban Quản trị – Hành chính", "Ban Đào tạo và Khoa học công nghệ", "Ban Công tác sinh viên", "Ban Tài chính – Kế toán", "Khoa Công nghệ thông tin và Chuyển đổi số"];
        var departments = departmentNames.Select(n => new Department { Name = n }).ToArray(); db.Departments.AddRange(departments);
        var types = new[] { "Công văn", "Thông báo", "Kế hoạch", "Quyết định", "Báo cáo" }.Select(n => new CatalogEntry { Kind = "DocumentType", Name = n }).ToArray(); db.CatalogEntries.AddRange(types);
        foreach (var name in new[] { "Trưởng đơn vị", "Chuyên viên", "Giảng viên" }) db.CatalogEntries.Add(new CatalogEntry { Kind = "Position", Name = name });
        foreach (var name in new[] { "Cơ quan giáo dục (giả lập)", "Đơn vị đối tác (giả lập)" }) db.CatalogEntries.Add(new CatalogEntry { Kind = "Organization", Name = name });
        var incomingRegister = new DocumentRegister { Name = "Sổ công văn đến", Direction = DocumentDirection.Incoming, NumberPattern = "{number}" };
        var outgoingRegister = new DocumentRegister { Name = "Sổ công văn đi", Direction = DocumentDirection.Outgoing }; db.Registers.AddRange(incomingRegister, outgoingRegister);
        db.Settings.AddRange(new SystemSetting { Key = "SchoolName", Value = "Trường Đại học Nguyễn Trãi" }, new SystemSetting { Key = "ReminderHours", Value = "48" });
        var folders = departments.Select(d => new ArchiveFolder { Name = "Hồ sơ công tác " + DateTime.UtcNow.AddHours(7).Year, DepartmentId = d.Id, Year = DateTime.UtcNow.AddHours(7).Year }).ToArray(); db.ArchiveFolders.AddRange(folders);
        await db.SaveChangesAsync(ct);
        var accounts = new List<ApplicationUser>();
        string[] roleNames = ["SystemAdmin", "ClericalStaff", "SchoolLeader", "DepartmentLeader", "Staff", "ReadOnly", "DepartmentLeader", "Staff", "DepartmentLeader", "Staff", "DepartmentLeader", "Staff"];
        string[] logins = ["admin", "vanthu", "lanhdao", "truongcntt", "canbocntt", "tracuu", "truongdaotao", "canbodaotao", "truongctsv", "canboctsv", "truongtaichinh", "canbotaichinh"];
        int[] departmentIndices = [1, 1, 0, 5, 5, 5, 2, 2, 3, 3, 4, 4];
        for (int i = 0; i < logins.Length; i++)
        {
            var user = new ApplicationUser { UserName = logins[i], Email = logins[i] + "@demo.invalid", EmailConfirmed = true, FullName = "Tài khoản demo · " + logins[i], DepartmentId = departments[departmentIndices[i]].Id, SchoolScope = i < 3, Position = roleNames[i] };
            Check(await users.CreateAsync(user, password)); Check(await users.AddToRoleAsync(user, roleNames[i])); accounts.Add(user);
        }
        var now = DateTime.UtcNow; var today = DateOnly.FromDateTime(now.AddHours(7));
        var root = Path.GetFullPath(config["Storage:Root"] ?? Path.Combine(AppContext.BaseDirectory, "App_Data", "attachments")); Directory.CreateDirectory(root);
        // A valid one-page PDF built with byte-accurate cross-reference offsets.
        var pdf = SamplePdf(); var stored = Guid.NewGuid().ToString("N") + ".pdf"; await File.WriteAllBytesAsync(Path.Combine(root, stored), pdf, ct); var hash = Convert.ToHexString(SHA256.HashData(pdf));
        string[] subjects = ["Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa", "Đề nghị phối hợp tổ chức hội thảo khoa học", "Thông báo rà soát cơ sở vật chất", "Kế hoạch tập huấn chuyển đổi số", "Báo cáo tổng kết hoạt động học kỳ", "Triển khai kế hoạch nâng cao chất lượng đào tạo", "Rà soát dữ liệu phục vụ kiểm định chất lượng"];
        for (var i = 0; i < 70; i++)
        {
            var incoming = i < 40; var index = i % 4; var leadIndex = new[] { 3, 6, 8, 10 }[index]; var staffIndex = leadIndex + 1;
            var department = departments[departmentIndices[leadIndex]];
            var status = incoming ? new[] { DocumentStatus.Draft, DocumentStatus.Registered, DocumentStatus.Assigned, DocumentStatus.Processing, DocumentStatus.ResultSubmitted, DocumentStatus.Completed, DocumentStatus.Archived }[i % 7] : new[] { DocumentStatus.Draft, DocumentStatus.PendingApproval, DocumentStatus.ChangesRequested, DocumentStatus.Approved, DocumentStatus.Issued, DocumentStatus.Archived }[i % 6];
            var numbered = incoming ? status != DocumentStatus.Draft : status is DocumentStatus.Issued or DocumentStatus.Archived;
            var d = new Document { Direction = incoming ? DocumentDirection.Incoming : DocumentDirection.Outgoing, Subject = subjects[i % subjects.Length] + $" — đợt {i + 1:00}", Content = "Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.", Reference = $"{i + 1:000}/DEMO", Organization = "Đơn vị minh họa " + (i % 5 + 1), DepartmentId = department.Id, TypeId = types[i % types.Length].Id, RegisterId = incoming ? incomingRegister.Id : outgoingRegister.Id, Status = status, CreatorId = incoming ? accounts[1].Id : accounts[staffIndex].Id, DocumentDate = today.AddDays(-(i % 65)), CreatedUtc = now.AddDays(-(i % 65)), UpdatedUtc = now.AddDays(-(i % 65)), Urgency = (Urgency)(i % 3), Access = i % 13 == 0 ? AccessLevel.Restricted : AccessLevel.Internal, Number = numbered ? i + 1 : null, RegistrationYear = numbered ? today.Year : null, OfficialNumber = numbered ? $"{i + 1:0000}" + (incoming ? "" : "/NTU-HC") : "", Tags = "demo, năm học" };
            if (incoming) d.Incoming = new() { ReceivedDate = d.DocumentDate, PageCount = 1 };
            else { d.Outgoing = new() { ExpectedSigner = "Người ký minh họa" }; d.Recipients.Add(new() { Name = "Đơn vị đối tác (giả lập)", SentUtc = status is DocumentStatus.Issued or DocumentStatus.Archived ? now.AddDays(-1) : null }); }
            d.Versions.Add(new() { Number = 1, Subject = d.Subject, Content = d.Content, AuthorId = d.CreatorId });
            d.Attachments.Add(new() { Version = 1, OriginalName = "Tài liệu minh họa.pdf", StorageName = stored, Size = pdf.Length, ContentType = "application/pdf", Sha256 = hash, UploaderId = d.CreatorId });
            if (incoming && status is not (DocumentStatus.Draft or DocumentStatus.Registered))
            {
                var workStatus = status switch { DocumentStatus.Assigned => WorkStatus.Waiting, DocumentStatus.Processing => WorkStatus.InProgress, DocumentStatus.ResultSubmitted => WorkStatus.Submitted, _ => WorkStatus.Completed };
                d.WorkItems.Add(new() { AssigneeId = accounts[staffIndex].Id, AssignedById = accounts[leadIndex].Id, IsLead = true, Instruction = "Rà soát nội dung và gửi báo cáo kết quả.", AssignedUtc=d.CreatedUtc.AddHours(2),DueUtc = now.AddHours((i % 6 - 2) * 24 + 8), Status = workStatus, Progress = workStatus == WorkStatus.Completed ? 100 : i % 80, Result = workStatus is WorkStatus.Submitted or WorkStatus.Completed ? "Đã hoàn tất rà soát dữ liệu mẫu." : "", CompletedUtc = workStatus == WorkStatus.Completed ? d.CreatedUtc.AddHours(22) : null });
            }
            if (!incoming && status is not DocumentStatus.Draft)
            {
                var approved = status is DocumentStatus.Approved or DocumentStatus.Issued or DocumentStatus.Archived;
                d.ApprovalSteps.Add(new() { Version = 1, Order = 1, ApproverId = accounts[leadIndex].Id, Approved = approved, ActedUtc = approved || status == DocumentStatus.ChangesRequested ? now.AddDays(-1) : null, Decision = approved ? "approve" : status == DocumentStatus.ChangesRequested ? "changes" : "", Note = status == DocumentStatus.ChangesRequested ? "Bổ sung thông tin tiến độ." : "" });
                if (approved) d.ApprovedVersion = 1;
                if (status is DocumentStatus.Issued or DocumentStatus.Archived) d.IssuedUtc = now.AddDays(-1);
            }
            d.SearchText = DocumentService.Search(d); d.History.Add(new() { ActorId = d.CreatorId, Action = "Khởi tạo dữ liệu minh họa", Note = "Lịch sử seed, không phải hoạt động thật", CreatedUtc = d.CreatedUtc });
            d.UrgencyEntryId = Guid.Parse($"30000000-0000-0000-0000-{(i%3+1):D12}");
            d.AccessEntryId = Guid.Parse($"30000000-0000-0000-0000-{(i%13==0?5:4):D12}");
            db.Documents.Add(d);
            if (status == DocumentStatus.Archived) db.ArchiveLinks.Add(new() { DocumentId = d.Id, FolderId = folders.Single(f => f.DepartmentId == department.Id).Id });
            if (d.WorkItems.Count > 0) db.Notifications.Add(new() { DocumentId = d.Id, UserId = accounts[staffIndex].Id, Message = "Bạn có công việc được phân công trong dữ liệu minh họa" });
        }
        db.Counters.AddRange(new DocumentNumberCounter { RegisterId = incomingRegister.Id, Year = today.Year, LastNumber = 40 }, new DocumentNumberCounter { RegisterId = outgoingRegister.Id, Year = today.Year, LastNumber = 70 });
        db.AuditLogs.Add(new() { ActorId = accounts[0].Id, Action = "Khởi tạo dữ liệu demo", EntityType = "System", Detail = "70 công văn, 12 tài khoản giả lập" });
        await db.SaveChangesAsync(ct);
    }
    private static void Check(IdentityResult result) { if (!result.Succeeded) throw new InvalidOperationException(string.Join("; ", result.Errors.Select(e => e.Description))); }
    public static byte[] SamplePdf()
    {
        var objects = new[] { "<< /Type /Catalog /Pages 2 0 R >>", "<< /Type /Pages /Kids [3 0 R] /Count 1 >>", "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>", "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>", "<< /Length 81 >>\nstream\nBT /F1 18 Tf 70 750 Td (NTU - DEMO DOCUMENT) Tj 0 -35 Td (Sample only.) Tj ET\nendstream" };
        var content = "BT /F1 18 Tf 70 750 Td (NTU - DEMO DOCUMENT) Tj 0 -35 Td (Sample only.) Tj ET\n"; objects[4] = $"<< /Length {Encoding.ASCII.GetByteCount(content)} >>\nstream\n{content}endstream";
        var s = new StringBuilder("%PDF-1.4\n"); var offsets = new List<int> { 0 };
        for (int i = 0; i < objects.Length; i++) { offsets.Add(Encoding.ASCII.GetByteCount(s.ToString())); s.Append($"{i + 1} 0 obj\n{objects[i]}\nendobj\n"); }
        var xref = Encoding.ASCII.GetByteCount(s.ToString()); s.Append($"xref\n0 6\n0000000000 65535 f \n"); foreach (var offset in offsets.Skip(1)) s.Append($"{offset:0000000000} 00000 n \n"); s.Append($"trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n{xref}\n%%EOF\n"); return Encoding.ASCII.GetBytes(s.ToString());
    }
}

