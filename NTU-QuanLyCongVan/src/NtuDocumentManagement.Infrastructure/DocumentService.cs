using System.Data;
using Microsoft.EntityFrameworkCore;
using Microsoft.Data.SqlClient;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public class DocumentService(AppDbContext db, INotificationPublisher publisher) : IDocumentService
{
    public IQueryable<Document> Visible(Actor a)
    {
        var incoming = a.Can("Incoming.View"); var outgoing = a.Can("Outgoing.View"); var restricted = a.Can("Documents.ViewRestricted");
        return db.Documents.Where(d => ((d.Direction == DocumentDirection.Incoming && incoming) || (d.Direction == DocumentDirection.Outgoing && outgoing))
            && (a.SchoolScope || d.DepartmentId == a.DepartmentId || d.CreatorId == a.Id || d.WorkItems.Any(w => w.AssigneeId == a.Id) || d.ApprovalSteps.Any(s => s.ApproverId == a.Id) || d.Recipients.Any(r => r.UserId == a.Id))
            && (d.Access == AccessLevel.Internal || (restricted && (d.CreatorId == a.Id || d.WorkItems.Any(w => w.AssigneeId == a.Id) || d.ApprovalSteps.Any(s => s.ApproverId == a.Id) || d.Recipients.Any(r => r.UserId == a.Id)))));
    }
    public IQueryable<Document> Filter(Actor a, DocumentFilter f)
    {
        var q = Visible(a).AsNoTracking();
        if (f.Direction.HasValue) q = q.Where(d => d.Direction == f.Direction);
        if (!string.IsNullOrWhiteSpace(f.Q)) { var term = TextSearch.Normalize(f.Q.Trim()); q = q.Where(d => d.SearchText.Contains(term)); }
        if (f.Status.HasValue) q = q.Where(d => d.Status == f.Status);
        if (f.DepartmentId.HasValue) q = q.Where(d => d.DepartmentId == f.DepartmentId);
        if (f.TypeId.HasValue) q = q.Where(d => d.TypeId == f.TypeId);
        if(f.FolderId.HasValue)q=q.Where(d=>db.ArchiveLinks.Any(l=>l.DocumentId==d.Id&&l.FolderId==f.FolderId));
        if(f.UrgencyEntryId.HasValue) q=q.Where(d=>d.UrgencyEntryId==f.UrgencyEntryId);
        if(f.AccessEntryId.HasValue) q=q.Where(d=>d.AccessEntryId==f.AccessEntryId);
        if (f.Urgency.HasValue) q = q.Where(d => d.Urgency == f.Urgency);
        if (f.Access.HasValue) q = q.Where(d => d.Access == f.Access);
        if (f.From.HasValue) q = q.Where(d => d.DocumentDate >= f.From);
        if (f.To.HasValue) q = q.Where(d => d.DocumentDate <= f.To);
        if (f.Year.HasValue) q = q.Where(d => d.DocumentDate.Year == f.Year);
        if (f.Overdue) { var now = DateTime.UtcNow; q = q.Where(d => d.WorkItems.Any(w => w.Status != WorkStatus.Completed && w.DueUtc < now)); }
        if (f.HasOpenWork) q = q.Where(d => d.WorkItems.Any(w => w.Status != WorkStatus.Completed));
        if (!string.IsNullOrEmpty(f.AssigneeId)) q = q.Where(d => d.WorkItems.Any(w => w.AssigneeId == f.AssigneeId));
        if (f.PendingMine) q = q.Where(d => d.Status == DocumentStatus.PendingApproval && d.ApprovalSteps.Any(s => s.Version == d.CurrentVersion && !s.ActedUtc.HasValue && s.ApproverId == a.Id && !d.ApprovalSteps.Any(p => p.Version == d.CurrentVersion && p.Order < s.Order && !p.Approved)));
        if (f.Archived) q = q.Where(d => d.Status == DocumentStatus.Archived);
        return q;
    }
    public async Task<PageResult<DocumentRow>> ListAsync(Actor a, DocumentFilter f, CancellationToken ct = default)
    {
        f.PageSize = Math.Clamp(f.PageSize, 5, 100); f.Page = Math.Clamp(f.Page,1,1000000);
        var q = Filter(a, f); var total = await q.CountAsync(ct);
        q = f.Sort switch { "subject" => q.OrderBy(d => d.Subject).ThenBy(d => d.Id), "number" => q.OrderByDescending(d => d.RegistrationYear).ThenByDescending(d => d.Number).ThenBy(d => d.Id), _ => q.OrderByDescending(d => d.DocumentDate).ThenByDescending(d => d.CreatedUtc).ThenBy(d => d.Id) };
        var items = await q.Skip((f.Page - 1) * f.PageSize).Take(f.PageSize).Select(d => new DocumentRow(d.Id, d.Direction, d.Subject, d.Reference, d.OfficialNumber, d.Organization, d.Department.Name, d.Type.Name, d.DocumentDate, d.Status, d.Urgency, d.Access, d.CurrentVersion, d.UrgencyEntry != null ? d.UrgencyEntry.Name : null, d.AccessEntry != null ? d.AccessEntry.Name : null)).ToListAsync(ct);
        return new(items, total, f.Page, f.PageSize);
    }
    public async Task<Document> GetAsync(Actor a, Guid id, CancellationToken ct = default) => await Visible(a).AsNoTracking().AsSplitQuery().Include(d => d.Department).Include(d => d.Type).Include(d => d.UrgencyEntry).Include(d => d.AccessEntry).Include(d => d.Register).Include(d => d.Incoming).Include(d => d.Outgoing).Include(d => d.Versions).Include(d => d.WorkItems).Include(d => d.ApprovalSteps).Include(d => d.Attachments).Include(d => d.Recipients).Include(d => d.History).Include(d => d.Comments).SingleOrDefaultAsync(d => d.Id == id, ct) ?? throw new BusinessException("Không tìm thấy hồ sơ hoặc bạn không có quyền truy cập.");
    public static void Demand(Actor a, string permission) { if (!a.Can(permission)) throw new BusinessException("Bạn không có quyền thực hiện thao tác này."); }
    public static void CheckVersion(Document d, string token)
    {
        if (string.IsNullOrEmpty(token) || token != Convert.ToBase64String(d.RowVersion)) throw new BusinessException("Hồ sơ đã thay đổi. Hãy tải lại trang để xem phiên bản mới trước khi tiếp tục.");
    }
    public void Record(Actor a, Document d, string action, string note = "")
    {
        d.UpdatedUtc = DateTime.UtcNow;
        db.Add(new DocumentHistory { DocumentId = d.Id, ActorId = a.Id, Action = action, Note = note });
        db.AuditLogs.Add(new AuditLog { ActorId = a.Id, Action = action, EntityType = "Document", EntityId = d.Id.ToString(), Detail = $"Trạng thái: {d.Status}; phiên bản: {d.CurrentVersion}", CorrelationId = System.Diagnostics.Activity.Current?.TraceId.ToString() ?? "" });
    }
    public void Notify(Document d, IEnumerable<string> users, string message)
    {
        foreach (var id in users.Distinct()) db.Notifications.Add(new Notification { DocumentId = d.Id, UserId = id, Message = message });
    }
    private static void Snapshot(Document d, string author) => d.Versions.Add(new DocumentVersion { Number = d.CurrentVersion, Subject = d.Subject, Content = d.Content, AuthorId = author });
    private static bool Editable(Document d) => d.Status is DocumentStatus.Draft or DocumentStatus.ChangesRequested or DocumentStatus.Rejected or DocumentStatus.Approved;
    public async Task<Guid> SaveAsync(Actor a, DocumentForm f, CancellationToken ct = default)
    {
        // MVC converts empty optional inputs to null. Normalize them before
        // assigning required storage columns; semantic required fields validate separately.
        f.Content ??= ""; f.Reference ??= ""; f.Tags ??= ""; f.Channel ??= ""; f.ExpectedSigner ??= ""; f.DateExceptionReason ??= "";
        var existing = f.Id.HasValue;
        var d = existing ? await Visible(a).Include(d => d.Incoming).Include(d => d.Outgoing).Include(d => d.Versions).SingleOrDefaultAsync(d => d.Id == f.Id, ct) ?? throw new BusinessException("Hồ sơ không khả dụng.") : new Document { Direction = f.Direction, CreatorId = a.Id };
        Demand(a, $"{d.Direction}.{(existing ? "Edit" : "Create")}");
        if (existing) { CheckVersion(d, f.RowVersion); if (!Editable(d) || (d.Direction == DocumentDirection.Outgoing && d.CreatorId != a.Id)) throw new BusinessException("Chỉ người soạn được sửa bản nháp, bản trả lại hoặc bản đã duyệt chưa phát hành."); d.CurrentVersion++; d.ApprovedVersion = null; d.Status = DocumentStatus.Draft; }
        if (!Enum.IsDefined(f.Direction) || !Enum.IsDefined(f.Access) || !Enum.IsDefined(f.Urgency)) throw new BusinessException("Giá trị danh mục không hợp lệ.");
        if (!a.SchoolScope && f.DepartmentId != a.DepartmentId) throw new BusinessException("Chỉ được tạo hồ sơ thuộc đơn vị của bạn.");
        // Resolve catalogue IDs on the server; posted enum values cannot lower security.
        var urgencyEntry = await ClassificationAsync("Urgency", f.UrgencyEntryId, d.UrgencyEntryId, (int)f.Urgency, ct);
        var accessEntry = await ClassificationAsync("AccessLevel", f.AccessEntryId, d.AccessEntryId, (int)f.Access, ct);
        f.Urgency = (Urgency)urgencyEntry.Behavior!.Value;
        f.Access = (AccessLevel)accessEntry.Behavior!.Value;
        d.UrgencyEntryId = urgencyEntry.Id; d.AccessEntryId = accessEntry.Id;
        if (f.Access == AccessLevel.Restricted && !a.Can("Documents.ViewRestricted")) throw new BusinessException("Bạn chưa được cấp quyền với hồ sơ hạn chế.");
        if (!await db.Departments.AnyAsync(x => x.Id == f.DepartmentId && x.Active, ct) || !await db.CatalogEntries.AnyAsync(x => x.Id == f.TypeId && x.Kind == "DocumentType" && x.Active, ct) || !await db.Registers.AnyAsync(x => x.Id == f.RegisterId && x.Direction == d.Direction && x.Active, ct)) throw new BusinessException("Đơn vị, loại văn bản hoặc sổ không hợp lệ.");
        if (d.Direction == DocumentDirection.Incoming && f.ReceivedDate < f.DocumentDate && (string.IsNullOrWhiteSpace(f.DateExceptionReason) || !a.Can("Incoming.Register"))) throw new BusinessException("Ngày nhận trước ngày ban hành cần quyền đăng ký và lý do ngoại lệ.");
        if (d.Direction == DocumentDirection.Incoming && !string.IsNullOrWhiteSpace(f.Reference) && await db.Documents.AnyAsync(x => x.Id != d.Id && x.Direction == d.Direction && x.Reference == f.Reference && x.Organization == f.Organization && x.DocumentDate == f.DocumentDate, ct)) throw new BusinessException("Đã có văn bản cùng số gốc, cơ quan gửi và ngày ban hành. Hãy kiểm tra hồ sơ trùng.");
        if (f.RelatedIncomingId.HasValue && !await Visible(a).AnyAsync(x => x.Id == f.RelatedIncomingId && x.Direction == DocumentDirection.Incoming, ct)) throw new BusinessException("Công văn đến liên quan không khả dụng.");
        var oldChannel = d.Incoming?.Channel ?? d.Outgoing?.Channel;
        if (!string.IsNullOrWhiteSpace(f.Channel) && f.Channel != oldChannel && !await db.CatalogEntries.AnyAsync(e=>e.Kind=="Channel"&&e.Active&&e.Name==f.Channel,ct)) throw new BusinessException("Hình thức tiếp nhận/phát hành đã ngừng sử dụng hoặc không thuộc danh mục.");
        d.Subject = f.Subject.Trim(); d.Content = f.Content; d.Reference = f.Reference; d.Organization = f.Organization; d.DepartmentId = f.DepartmentId; d.TypeId = f.TypeId; d.RegisterId = f.RegisterId; d.DocumentDate = f.DocumentDate; d.Urgency = f.Urgency; d.Access = f.Access; d.Tags = f.Tags;
        if (d.Direction == DocumentDirection.Incoming) { d.Incoming ??= new(); d.Incoming.ReceivedDate = f.ReceivedDate; d.Incoming.PageCount = f.PageCount; d.Incoming.Channel = f.Channel; d.Incoming.DateExceptionReason = f.DateExceptionReason; }
        else { d.Outgoing ??= new(); d.Outgoing.Channel = f.Channel; d.Outgoing.ExpectedSigner = f.ExpectedSigner; d.Outgoing.RelatedIncomingId = f.RelatedIncomingId; }
        d.SearchText = Search(d); Snapshot(d, a.Id);
        if (!existing) db.Documents.Add(d);
        Record(a, d, existing ? "Cập nhật phiên bản" : "Tạo bản nháp");
        await SaveChangesAsync(ct); return d.Id;
    }
    private async Task<CatalogEntry> ClassificationAsync(string kind, Guid? id, Guid? previous, int fallback, CancellationToken ct)
    {
        var query = db.CatalogEntries.Where(e => e.Kind == kind);
        var entry = id.HasValue ? await query.SingleOrDefaultAsync(e => e.Id == id, ct)
            : await query.Where(e => e.Active && e.Behavior == fallback).OrderBy(e => e.Name).FirstOrDefaultAsync(ct);
        if (entry == null || (!entry.Active && entry.Id != previous) || !entry.Behavior.HasValue)
            throw new BusinessException("Độ khẩn hoặc mức truy cập không khả dụng. Hãy chọn lại danh mục.");
        return entry;
    }
    public static string Search(Document d) => TextSearch.Normalize($"{d.Subject} {d.Reference} {d.OfficialNumber} {d.Organization} {d.Tags} {d.Number} {d.Content}");
    private async Task SaveChangesAsync(CancellationToken ct) { try { await db.SaveChangesAsync(ct); } catch (DbUpdateConcurrencyException) { throw new BusinessException("Có người vừa cập nhật hồ sơ. Hãy tải lại trang; dữ liệu của bạn chưa được ghi đè."); } }
    public async Task ExecuteAsync(Actor a, Guid id, string action, ActionForm f, CancellationToken ct = default)
    {
        f.Note ??= "";
        if(f.Note.Length>ActionValidation.NoteLimit(action))throw new BusinessException($"Nội dung thao tác này tối đa {ActionValidation.NoteLimit(action)} ký tự. Dữ liệu chưa được lưu.");
        if(action=="progress" && f.Progress is <0 or >100)throw new BusinessException("Tiến độ phải từ 0 đến 100%.");
        if (action is "register" or "issue") { await AllocateAsync(a, id, action, f, ct); return; }
        await using var tx = await db.Database.BeginTransactionAsync(ct);
        var d = await Visible(a).AsSplitQuery().Include(d => d.WorkItems).Include(d => d.ApprovalSteps).Include(d => d.Recipients).Include(d => d.Attachments).SingleOrDefaultAsync(d => d.Id == id, ct) ?? throw new BusinessException("Hồ sơ không khả dụng.");
        CheckVersion(d, f.RowVersion);
        if(action is "assign" or "confirm" or "supplement" or "approve-extension" or "reject-extension" or "transfer")
            if(!ResourceAccess.CanManageIncoming(a,d))throw new BusinessException("Bạn không có quyền điều hành hồ sơ của đơn vị này; quyền phối hợp chỉ cho phép xem và xử lý việc được giao.");
        if(action is "archive" or "reopen" or "recall" or "sent" or "received" or "approve" or "changes" or "reject")
            if(!ResourceAccess.CanManageUnit(a,d))throw new BusinessException("Thao tác điều hành này nằm ngoài phạm vi đơn vị của bạn.");
        if (d.Status == DocumentStatus.Archived && action != "reopen") throw new BusinessException("Hồ sơ đã lưu trữ bị khóa. Cần mở lại với lý do.");
        var recipients = new List<string> { d.CreatorId };
        WorkItem Work() => d.WorkItems.SingleOrDefault(w => w.Id == f.WorkId) ?? throw new BusinessException("Công việc không thuộc hồ sơ.");
        void RequireStatus(params DocumentStatus[] values) { if (!values.Contains(d.Status)) throw new BusinessException("Thao tác không hợp lệ ở trạng thái hiện tại."); }
        void Reason() { if (string.IsNullOrWhiteSpace(f.Note)) throw new BusinessException("Vui lòng nhập lý do / nội dung xử lý."); }
        switch (action)
        {
            case "assign":
                Demand(a, "Incoming.Assign"); if (d.Direction != DocumentDirection.Incoming) throw new BusinessException("Chỉ phân công công văn đến."); RequireStatus(DocumentStatus.Registered, DocumentStatus.Assigned, DocumentStatus.Processing); Reason();
                var user = await db.Users.SingleOrDefaultAsync(u => u.Id == f.AssigneeId && u.Active && (!u.LockoutEnd.HasValue || u.LockoutEnd <= DateTimeOffset.UtcNow), ct) ?? throw new BusinessException("Người xử lý không hợp lệ.");
                if (!await UserHasPermissionAsync(user.Id, "Work.Process", ct) || (d.Access == AccessLevel.Restricted && !await UserHasPermissionAsync(user.Id, "Documents.ViewRestricted", ct))) throw new BusinessException("Người được giao chưa đủ quyền xử lý hoặc quyền xem hồ sơ hạn chế.");
                if (!a.SchoolScope && user.DepartmentId != a.DepartmentId) throw new BusinessException("Không được phân công ngoài đơn vị.");
                if (!f.DueDate.HasValue) throw new BusinessException("Chọn hạn xử lý.");
                if (f.ParentWorkId.HasValue && !WorkHierarchy.CanAddChild(d, f.ParentWorkId.Value)) throw new BusinessException("Công việc cha và các cấp cha phải đang chờ hoặc đang xử lý, thuộc cùng hồ sơ; không thêm việc con khi cha đã nộp hoặc hoàn thành.");
                if (d.WorkItems.Any(w => w.IsLead && w.Status != WorkStatus.Completed) && f.IsLead) throw new BusinessException("Đã có người chủ trì; hãy chuyển người xử lý hoặc chọn phối hợp.");
                d.WorkItems.Add(new WorkItem { ParentId = f.ParentWorkId, AssigneeId = user.Id, AssignedById = a.Id, IsLead = f.IsLead, Instruction = f.Note, DueUtc = Labels.EndOfDayUtc(f.DueDate.Value) }); d.Status = DocumentStatus.Assigned; recipients.Add(user.Id); break;
            case "accept":
                Demand(a, "Work.Process"); var accept = Work(); if (accept.AssigneeId != a.Id || accept.Status != WorkStatus.Waiting) throw new BusinessException("Chỉ người được giao có thể tiếp nhận công việc đang chờ."); accept.Status = WorkStatus.InProgress; d.Status = DocumentStatus.Processing; break;
            case "progress":
            case "result":
                Demand(a, "Work.Process"); var work = Work(); if (work.AssigneeId != a.Id || work.Status != WorkStatus.InProgress) throw new BusinessException("Công việc chưa tiếp nhận hoặc không thuộc bạn."); Reason(); if(action=="result" && WorkHierarchy.HasOpenDescendants(d,work.Id))throw new BusinessException("Cần hoàn thành và xác nhận tất cả công việc con trước khi nộp kết quả tổng hợp của cha."); work.Progress = action == "result" ? 100 : f.Progress; work.Result = f.Note;
                if (action == "result") { work.Status = WorkStatus.Submitted; if (d.WorkItems.All(w => w.Status is WorkStatus.Submitted or WorkStatus.Completed)) d.Status = DocumentStatus.ResultSubmitted; recipients.Add(work.AssignedById); }
                break;
            case "confirm":
            case "supplement":
                Demand(a, "Incoming.Assign"); var review = Work(); if(!ResourceAccess.CanReviewWork(a,d,review))throw new BusinessException("Không được tự xác nhận hoặc yêu cầu bổ sung kết quả của chính mình; cần lãnh đạo khác xem xét."); if (review.Status != WorkStatus.Submitted) throw new BusinessException("Chưa có kết quả cần xác nhận.");
                if(action=="confirm" && WorkHierarchy.HasOpenDescendants(d,review.Id))throw new BusinessException("Không thể xác nhận công việc cha khi còn công việc con chưa hoàn thành.");
                if (action == "supplement") { Reason(); review.Status = WorkStatus.InProgress; d.Status = DocumentStatus.Processing; } else { review.Status = WorkStatus.Completed; review.CompletedUtc = DateTime.UtcNow; if (d.WorkItems.All(w => w.Status == WorkStatus.Completed)) d.Status = DocumentStatus.Completed; }
                recipients.Add(review.AssigneeId); break;
            case "extension":
                Demand(a, "Work.Process"); var extension = Work(); Reason(); if (extension.AssigneeId != a.Id || extension.Status == WorkStatus.Completed || !f.DueDate.HasValue) throw new BusinessException("Không thể xin gia hạn."); var due = Labels.EndOfDayUtc(f.DueDate.Value); if (due <= extension.DueUtc) throw new BusinessException("Hạn mới phải sau hạn hiện tại."); extension.RequestedDueUtc = due; extension.ExtensionReason = f.Note; recipients.Add(extension.AssignedById); break;
            case "approve-extension":
            case "reject-extension":
                Demand(a, "Incoming.Assign"); var extend = Work(); Reason(); if(!ResourceAccess.CanReviewWork(a,d,extend))throw new BusinessException("Không được tự phê duyệt hoặc từ chối yêu cầu gia hạn của chính mình."); if (!extend.RequestedDueUtc.HasValue || extend.Status == WorkStatus.Completed) throw new BusinessException("Không có yêu cầu gia hạn đang chờ."); if (action == "approve-extension") extend.DueUtc = extend.RequestedDueUtc.Value; extend.RequestedDueUtc = null; recipients.Add(extend.AssigneeId); break;
            case "transfer":
                Demand(a, "Incoming.Assign"); var transfer = Work(); Reason(); var next = await db.Users.SingleOrDefaultAsync(u => u.Id == f.NewAssigneeId && u.Active && (!u.LockoutEnd.HasValue || u.LockoutEnd <= DateTimeOffset.UtcNow), ct) ?? throw new BusinessException("Người xử lý mới không hợp lệ."); if (!a.SchoolScope && next.DepartmentId != a.DepartmentId) throw new BusinessException("Người xử lý ngoài đơn vị."); if (transfer.Status == WorkStatus.Completed) throw new BusinessException("Công việc đã hoàn thành."); if (!await UserHasPermissionAsync(next.Id, "Work.Process", ct) || (d.Access == AccessLevel.Restricted && !await UserHasPermissionAsync(next.Id, "Documents.ViewRestricted", ct))) throw new BusinessException("Người xử lý mới chưa đủ quyền."); transfer.AssigneeId = next.Id; transfer.Status = WorkStatus.Waiting; transfer.Progress=0;transfer.Result="";transfer.CompletedUtc=null; transfer.RequestedDueUtc = null;transfer.ExtensionReason=""; d.Status = DocumentStatus.Assigned; recipients.Add(next.Id); break;
            case "submit":
                f.ApproverIds = f.ApproverIds.Where(x => !string.IsNullOrWhiteSpace(x)).ToArray();
                Demand(a, "Outgoing.Submit"); if (d.Direction != DocumentDirection.Outgoing || d.CreatorId != a.Id) throw new BusinessException("Chỉ người soạn được trình công văn đi."); RequireStatus(DocumentStatus.Draft, DocumentStatus.ChangesRequested, DocumentStatus.Rejected);
                if (!d.Attachments.Any(x => x.Version == d.CurrentVersion)) throw new BusinessException("Tải tài liệu phiên bản hiện tại trước khi trình duyệt.");
                if (f.ApproverIds.Length is < 1 or > 5 || f.ApproverIds.Distinct().Count() != f.ApproverIds.Length || f.ApproverIds.Contains(a.Id)) throw new BusinessException("Chọn 1–5 người duyệt khác nhau; người soạn không được tự duyệt.");
                if (d.ApprovalSteps.Any(x => x.Version == d.CurrentVersion)) { d.CurrentVersion++; d.Versions.Add(new DocumentVersion { Number = d.CurrentVersion, Subject = d.Subject, Content = d.Content, AuthorId = a.Id }); foreach (var file in d.Attachments.Where(x => x.Version == d.CurrentVersion - 1).ToList()) db.Attachments.Add(new DocumentAttachment { DocumentId = d.Id, Version = d.CurrentVersion, OriginalName = file.OriginalName, StorageName = file.StorageName, Size = file.Size, ContentType = file.ContentType, Sha256 = file.Sha256, UploaderId = file.UploaderId }); }
                for (var i = 0; i < f.ApproverIds.Length; i++)
                {
                    var approver = await db.Users.SingleOrDefaultAsync(x => x.Id == f.ApproverIds[i] && x.Active && (!x.LockoutEnd.HasValue || x.LockoutEnd <= DateTimeOffset.UtcNow), ct) ?? throw new BusinessException("Người duyệt không hợp lệ.");
                    var roleIds = db.UserRoles.Where(x => x.UserId == approver.Id).Select(x => x.RoleId);
                    if (!await db.RoleClaims.AnyAsync(x => roleIds.Contains(x.RoleId) && x.ClaimType == "permission" && x.ClaimValue == "Outgoing.Approve", ct) || (!approver.SchoolScope && approver.DepartmentId != d.DepartmentId) || (d.Access == AccessLevel.Restricted && !await db.RoleClaims.AnyAsync(x => roleIds.Contains(x.RoleId) && x.ClaimType == "permission" && x.ClaimValue == "Documents.ViewRestricted", ct))) throw new BusinessException("Người duyệt không đủ quyền hoặc phạm vi hồ sơ.");
                    d.ApprovalSteps.Add(new ApprovalStep { Version = d.CurrentVersion, Order = i + 1, ApproverId = approver.Id });
                }
                d.Status = DocumentStatus.PendingApproval; d.ApprovedVersion = null; recipients.Add(f.ApproverIds[0]); break;
            case "approve":
            case "changes":
            case "reject":
                Demand(a, "Outgoing.Approve"); RequireStatus(DocumentStatus.PendingApproval);
                var step = d.ApprovalSteps.Where(x => x.Version == d.CurrentVersion && !x.ActedUtc.HasValue).OrderBy(x => x.Order).FirstOrDefault() ?? throw new BusinessException("Không có bước duyệt đang chờ.");
                if (d.CreatorId == a.Id || step.ApproverId != a.Id) throw new BusinessException("Bạn không phải người duyệt ở cấp hiện tại hoặc là người soạn.");
                if (action != "approve") Reason(); step.ActedUtc = DateTime.UtcNow; step.Decision = action; step.Note = f.Note; step.Approved = action == "approve";
                if (action == "changes") d.Status = DocumentStatus.ChangesRequested;
                else if (action == "reject") d.Status = DocumentStatus.Rejected;
                else { var following = d.ApprovalSteps.Where(x => x.Version == d.CurrentVersion && x.Order > step.Order).OrderBy(x => x.Order).FirstOrDefault(); if (following == null) { d.Status = DocumentStatus.Approved; d.ApprovedVersion = d.CurrentVersion; } else recipients.Add(following.ApproverId); }
                break;
            case "recipient":
                Demand(a, "Outgoing.Edit"); if (d.Direction != DocumentDirection.Outgoing || d.CreatorId != a.Id) throw new BusinessException("Chỉ người soạn được thêm nơi nhận trước phát hành."); RequireStatus(DocumentStatus.Draft, DocumentStatus.ChangesRequested, DocumentStatus.Rejected); Reason();
                if (!string.IsNullOrWhiteSpace(f.AssigneeId) && (!await db.Users.AnyAsync(u => u.Id == f.AssigneeId && u.Active && (!u.LockoutEnd.HasValue || u.LockoutEnd <= DateTimeOffset.UtcNow), ct) || !await UserHasPermissionAsync(f.AssigneeId, "Outgoing.View", ct) || (d.Access == AccessLevel.Restricted && !await UserHasPermissionAsync(f.AssigneeId, "Documents.ViewRestricted", ct)))) throw new BusinessException("Người nhận nội bộ không có quyền xem loại hồ sơ này.");
                d.Recipients.Add(new DocumentRecipient { Name = f.Note, UserId = string.IsNullOrWhiteSpace(f.AssigneeId) ? null : f.AssigneeId }); break;
            case "sent":
            case "received":
                Demand(a, "Outgoing.Issue"); RequireStatus(DocumentStatus.Issued); var receiver = d.Recipients.SingleOrDefault(r => r.Id == f.RecipientId) ?? throw new BusinessException("Nơi nhận không hợp lệ."); if (action == "sent") receiver.SentUtc ??= DateTime.UtcNow; else { if (!receiver.SentUtc.HasValue) throw new BusinessException("Cần ghi nhận đã gửi trước."); receiver.ReceivedUtc ??= DateTime.UtcNow; }
                break;
            case "recall":
                Demand(a, "Outgoing.Issue"); RequireStatus(DocumentStatus.Issued); Reason(); d.Status = DocumentStatus.Recalled; recipients.AddRange(d.Recipients.Where(r => r.UserId != null).Select(r => r.UserId!)); break;
            case "archive":
                Demand(a, "Documents.Archive"); RequireStatus(DocumentStatus.Completed, DocumentStatus.Issued, DocumentStatus.Recalled);
                if (!f.FolderId.HasValue || !await db.ArchiveFolders.AnyAsync(x => x.Id == f.FolderId && x.DepartmentId == d.DepartmentId, ct)) throw new BusinessException("Chọn hồ sơ lưu trữ thuộc cùng đơn vị.");
                if (d.Status == DocumentStatus.Issued && d.Recipients.Any(x => !x.SentUtc.HasValue)) throw new BusinessException("Cần ghi nhận gửi tới tất cả nơi nhận trước khi lưu trữ.");
                if (!await db.ArchiveLinks.AnyAsync(x => x.FolderId == f.FolderId && x.DocumentId == d.Id, ct)) db.ArchiveLinks.Add(new ArchiveDocumentLink { FolderId = f.FolderId.Value, DocumentId = d.Id }); d.StatusBeforeArchive = d.Status; d.Status = DocumentStatus.Archived; break;
            case "reopen":
                Demand(a, "Documents.Reopen"); RequireStatus(DocumentStatus.Archived); Reason(); d.Status = d.StatusBeforeArchive ?? (d.Direction == DocumentDirection.Incoming ? DocumentStatus.Completed : DocumentStatus.Issued); break;
            case "comment":
                if (!a.Can("Work.Process") && !a.Can("Incoming.Edit") && !a.Can("Outgoing.Edit") && !a.Can("Outgoing.Approve")) throw new BusinessException("Tài khoản tra cứu không được ghi bình luận.");
                Reason(); db.Add(new DocumentComment { DocumentId = d.Id, AuthorId = a.Id, Content = f.Note }); break;
            default: throw new BusinessException("Thao tác không được hỗ trợ.");
        }
        if(action is "assign" or "accept" or "progress" or "result" or "confirm" or "supplement" or "transfer") WorkHierarchy.RefreshDocumentState(d);
        Record(a, d, ActionLabel(action), f.Note);
        Notify(d, recipients.Where(x => x != a.Id), ActionLabel(action));
        await SaveChangesAsync(ct); await tx.CommitAsync(ct); await publisher.PublishAsync(recipients, ct);
    }
    public static string ActionLabel(string action) => action switch { "assign" => "Phân công xử lý", "accept" => "Tiếp nhận công việc", "progress" => "Cập nhật tiến độ", "result" => "Nộp kết quả", "confirm" => "Xác nhận kết quả", "supplement" => "Yêu cầu bổ sung", "extension" => "Xin gia hạn", "approve-extension" => "Duyệt gia hạn", "reject-extension" => "Từ chối gia hạn", "transfer" => "Chuyển người xử lý", "submit" => "Trình phê duyệt", "approve" => "Phê duyệt", "changes" => "Yêu cầu chỉnh sửa", "reject" => "Từ chối", "recipient" => "Thêm nơi nhận", "sent" => "Ghi nhận đã gửi", "received" => "Ghi nhận tiếp nhận", "recall" => "Thu hồi", "archive" => "Lưu trữ", "reopen" => "Mở lại hồ sơ", "register" => "Đăng ký vào sổ", "issue" => "Cấp số và phát hành", _ => "Bình luận" };
    private async Task AllocateAsync(Actor a, Guid id, string action, ActionForm f, CancellationToken ct)
    {
        Demand(a, action == "register" ? "Incoming.Register" : "Outgoing.Issue");
        for (var attempt = 0; ; attempt++)
        {
            await using var tx = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
            try
            {
                await SqlServerNumberLock.AcquireAsync(db, ct);
                var d = await Visible(a).AsSplitQuery().Include(x => x.Register).Include(x => x.Attachments).Include(x => x.Recipients).SingleOrDefaultAsync(x => x.Id == id, ct) ?? throw new BusinessException("Hồ sơ không khả dụng.");
                if(!ResourceAccess.CanManageUnit(a,d))throw new BusinessException("Bạn không có quyền đăng ký/phát hành hồ sơ ngoài đơn vị.");
                if (d.Number.HasValue && ((action == "register" && d.Direction == DocumentDirection.Incoming) || (action == "issue" && d.Direction == DocumentDirection.Outgoing))) { await tx.CommitAsync(ct); return; }
                CheckVersion(d, f.RowVersion);
                if (!d.Register.Active) throw new BusinessException("Sổ văn bản đã ngừng sử dụng.");
                if (action == "register" && (d.Direction != DocumentDirection.Incoming || d.Status != DocumentStatus.Draft)) throw new BusinessException("Chỉ đăng ký công văn đến đang nháp.");
                if (action == "issue" && (d.Direction != DocumentDirection.Outgoing || d.Status != DocumentStatus.Approved || d.ApprovedVersion != d.CurrentVersion || !d.Attachments.Any(x => x.Version == d.CurrentVersion) || d.Recipients.Count == 0)) throw new BusinessException("Cần duyệt đúng phiên bản hiện tại, có tệp và nơi nhận trước khi phát hành.");
                var year = DateTime.UtcNow.AddHours(7).Year;
                var counter = await db.Counters.SingleOrDefaultAsync(x => x.RegisterId == d.RegisterId && x.Year == year, ct);
                if (counter == null) { counter = new() { RegisterId = d.RegisterId, Year = year }; db.Counters.Add(counter); }
                counter.LastNumber++; d.Number = counter.LastNumber; d.RegistrationYear = year;
                d.OfficialNumber = d.Register.NumberPattern.Replace("{number}", counter.LastNumber.ToString("D4")).Replace("{year}", year.ToString());
                if (action == "issue") { d.IssuedUtc = DateTime.UtcNow; d.Status = DocumentStatus.Issued; } else d.Status = DocumentStatus.Registered;
                var receivers = d.Recipients.Where(r => r.UserId != null).Select(r => r.UserId!).Append(d.CreatorId).Distinct().ToList();
                d.SearchText = Search(d); Record(a, d, ActionLabel(action)); Notify(d, receivers, ActionLabel(action));
                await db.SaveChangesAsync(ct); await tx.CommitAsync(ct); await publisher.PublishAsync(receivers, ct); return;
            }
            catch (Exception ex) when (attempt < 3 && IsRetryable(ex))
            { await tx.RollbackAsync(ct); db.ChangeTracker.Clear(); await Task.Delay(60 * (attempt + 1), ct); }
        }
    }
    private static bool IsRetryable(Exception ex) => ex is DbUpdateConcurrencyException || ex is SqlException { Number: 2601 or 2627 or 1205 } || (ex.InnerException != null && IsRetryable(ex.InnerException));
    private Task<bool> UserHasPermissionAsync(string userId, string permission, CancellationToken ct) => db.UserRoles.AnyAsync(r => r.UserId == userId && db.RoleClaims.Any(c => c.RoleId == r.RoleId && c.ClaimType == "permission" && c.ClaimValue == permission), ct);
    public async Task<FormLookups> LookupsAsync(Actor a, DocumentDirection? direction = null, CancellationToken ct = default)
    {
        var lookups = new FormLookups(
        await db.Departments.AsNoTracking().Where(x => x.Active && (a.SchoolScope || x.Id == a.DepartmentId)).OrderBy(x => x.Name).Select(x => new Lookup(x.Id, x.Name)).ToListAsync(ct),
        await db.CatalogEntries.AsNoTracking().Where(x => x.Active && x.Kind == "DocumentType").OrderBy(x => x.Name).Select(x => new Lookup(x.Id, x.Name)).ToListAsync(ct),
        await db.Registers.AsNoTracking().Where(x => x.Active && (!direction.HasValue || x.Direction == direction)).Select(x => new Lookup(x.Id, x.Name)).ToListAsync(ct),
        await db.Users.AsNoTracking().Where(x => x.Active && (!x.LockoutEnd.HasValue || x.LockoutEnd <= DateTimeOffset.UtcNow) && (a.SchoolScope || x.DepartmentId == a.DepartmentId || x.SchoolScope)).OrderBy(x => x.FullName).Select(x => new UserLookup(x.Id, x.FullName, x.DepartmentId,
            db.UserRoles.Any(r => r.UserId == x.Id && db.RoleClaims.Any(c => c.RoleId == r.RoleId && c.ClaimType == "permission" && c.ClaimValue == "Outgoing.Approve")),
            db.UserRoles.Any(r => r.UserId == x.Id && db.RoleClaims.Any(c => c.RoleId == r.RoleId && c.ClaimType == "permission" && c.ClaimValue == "Work.Process")),
            db.UserRoles.Any(r => r.UserId == x.Id && db.RoleClaims.Any(c => c.RoleId == r.RoleId && c.ClaimType == "permission" && c.ClaimValue == "Documents.ViewRestricted")), x.SchoolScope)).ToListAsync(ct));
        return lookups with { Catalogs = await db.CatalogEntries.AsNoTracking().Where(e => e.Kind != "DocumentType").OrderBy(e => e.Name).ToListAsync(ct) };
    }
    public async Task<DashboardData> DashboardAsync(Actor a, DocumentFilter f, CancellationToken ct = default)
    {
        var q = Filter(a, f); var now = DateTime.UtcNow; var ids = q.Select(d => d.Id);
        var work = db.WorkItems.AsNoTracking().Where(w => ids.Contains(w.DocumentId));
        var grouped = await q.GroupBy(d => new { d.DocumentDate.Month, d.Direction }).Select(g => new { g.Key.Month, g.Key.Direction, Count = g.Count() }).ToListAsync(ct);
        var statuses = await q.GroupBy(d => d.Status).Select(g => new { Status = g.Key, Count = g.Count() }).ToListAsync(ct);
        return new(await q.CountAsync(d => d.Direction == DocumentDirection.Incoming, ct), await q.CountAsync(d => d.Direction == DocumentDirection.Outgoing, ct), await work.CountAsync(w => w.Status != WorkStatus.Completed, ct), await work.CountAsync(w => w.Status != WorkStatus.Completed && w.DueUtc < now, ct), await q.CountAsync(d => d.Status == DocumentStatus.PendingApproval, ct), Enumerable.Range(1, 12).ToList(), Enumerable.Range(1, 12).Select(m => grouped.Where(x => x.Month == m && x.Direction == DocumentDirection.Incoming).Sum(x => x.Count)).ToList(), Enumerable.Range(1, 12).Select(m => grouped.Where(x => x.Month == m && x.Direction == DocumentDirection.Outgoing).Sum(x => x.Count)).ToList(), statuses.ToDictionary(x => x.Status.Vi(), x => x.Count), await work.Include(w => w.Document).Where(w => w.Status != WorkStatus.Completed).OrderBy(w => w.DueUtc).Take(6).ToListAsync(ct), await db.Set<DocumentHistory>().AsNoTracking().Where(h => ids.Contains(h.DocumentId)).Include(h => h.Document).OrderByDescending(h => h.CreatedUtc).Take(6).ToListAsync(ct));
    }
    public async Task<List<Notification>> NotificationsAsync(Actor a, CancellationToken ct = default,int page=1) { var ids = Visible(a).Select(d => d.Id); return await db.Notifications.AsNoTracking().Where(n => n.UserId == a.Id && ids.Contains(n.DocumentId)).OrderByDescending(n => n.CreatedUtc).ThenBy(n=>n.Id).Skip((Math.Clamp(page,1,1000000)-1)*30).Take(30).ToListAsync(ct); }
    public async Task<(int Total,int Unread)> NotificationCountsAsync(Actor a, CancellationToken ct=default)
    {
        var ids = Visible(a).Select(d => d.Id);
        var counts = await db.Notifications.AsNoTracking()
            .Where(n => n.UserId == a.Id && ids.Contains(n.DocumentId))
            .GroupBy(n => 1)
            .Select(g => new { Total = g.Count(), Unread = g.Count(n => !n.IsRead) })
            .SingleOrDefaultAsync(ct);
        return counts == null ? (0, 0) : (counts.Total, counts.Unread);
    }
    public async Task<ReportData> ReportsAsync(Actor a, DocumentFilter f, CancellationToken ct = default)
    {
        Demand(a, "Reports.View"); var q = Filter(a, f); var ids = q.Select(d => d.Id); var now = DateTime.UtcNow;
        var departments = await q.GroupBy(d => d.Department.Name).Select(g => new CountMetric(g.Key, g.Count(d => d.Direction == DocumentDirection.Incoming), g.Count(d => d.Direction == DocumentDirection.Outgoing))).ToListAsync(ct);
        var types = await q.GroupBy(d => d.Type.Name).Select(g => new CountMetric(g.Key, g.Count(d => d.Direction == DocumentDirection.Incoming), g.Count(d => d.Direction == DocumentDirection.Outgoing))).ToListAsync(ct);
        var work = db.WorkItems.AsNoTracking().Where(w => ids.Contains(w.DocumentId));
        var summary = await (from w in work join u in db.Users on w.AssigneeId equals u.Id group w by new{u.Id,u.FullName,u.UserName} into g select new { Name = g.Key.FullName+" ("+g.Key.UserName+")", Completed = g.Count(w => w.Status == WorkStatus.Completed), OnTime = g.Count(w => w.Status == WorkStatus.Completed && w.CompletedUtc <= w.DueUtc), Overdue = g.Count(w => w.Status != WorkStatus.Completed && w.DueUtc < now), Waiting = g.Count(w => w.Status != WorkStatus.Completed), Average = g.Average(w => w.Status == WorkStatus.Completed && w.CompletedUtc.HasValue ? (double?)EF.Functions.DateDiffMinute(w.AssignedUtc, w.CompletedUtc.Value) : null) }).ToListAsync(ct);
        return new(departments, types, summary.Select(x => new WorkMetric(x.Name, x.Completed, x.OnTime, x.Overdue, x.Waiting, Math.Round((x.Average ?? 0) / 60, 1))).ToList());
    }
    public async Task ReadNotificationAsync(Actor a, Guid id, CancellationToken ct = default) { var ids = Visible(a).Select(d => d.Id); var n = await db.Notifications.SingleOrDefaultAsync(n => n.Id == id && n.UserId == a.Id && ids.Contains(n.DocumentId), ct) ?? throw new BusinessException("Thông báo không khả dụng."); n.IsRead = true; await db.SaveChangesAsync(ct); }
    public Task<List<ArchiveFolder>> FoldersAsync(Actor a, CancellationToken ct = default) => db.ArchiveFolders.AsNoTracking().Include(f => f.Department).Where(f => a.SchoolScope || f.DepartmentId == a.DepartmentId).OrderByDescending(x => x.Year).ToListAsync(ct);
    public async Task<Guid> CreateFolderAsync(Actor a, string name, int year, CancellationToken ct = default) { Demand(a, "Documents.Archive"); if (string.IsNullOrWhiteSpace(name) || name.Length > 200 || year is < 2000 or > 2200) throw new BusinessException("Tên hồ sơ hoặc năm không hợp lệ."); var f = new ArchiveFolder { Name = name, Year = year, DepartmentId = a.DepartmentId }; db.Add(f); db.AuditLogs.Add(new AuditLog { ActorId = a.Id, Action = "Tạo hồ sơ lưu trữ", EntityType = "ArchiveFolder", EntityId = f.Id.ToString() }); await db.SaveChangesAsync(ct); return f.Id; }
}





