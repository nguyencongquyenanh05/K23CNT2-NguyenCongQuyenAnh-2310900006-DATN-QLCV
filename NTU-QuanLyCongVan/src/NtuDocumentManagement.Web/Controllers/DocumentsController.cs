using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Text.Json;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;
using NtuDocumentManagement.Infrastructure;
using NtuDocumentManagement.Web.Models;
using NtuDocumentManagement.Web.Services;

namespace NtuDocumentManagement.Web.Controllers;

[Authorize]
public class DocumentsController(IDocumentService documents, ActorAccessor actors, AppDbContext db) : Controller
{
    public async Task<IActionResult> Index(DocumentFilter filter, CancellationToken ct) { var a = await actors.GetAsync(User); return View(new DocumentListModel(await documents.ListAsync(a, filter, ct), filter, await documents.LookupsAsync(a, ct: ct), a, filter.PendingMine ? "Chờ phê duyệt" : filter.Archived ? "Tra cứu hồ sơ lưu trữ" : filter.Direction == DocumentDirection.Incoming ? "Công văn đến" : filter.Direction == DocumentDirection.Outgoing ? "Công văn đi" : "Tra cứu công văn",await documents.FoldersAsync(a,ct))); }
    public async Task<IActionResult> Details(Guid id, CancellationToken ct)
    {
        if(TempData["FailedAction"] is string saved)ViewData["ActionAttempt"]=JsonSerializer.Deserialize<ActionAttempt>(saved);
        try { var a = await actors.GetAsync(User); return View(new DocumentDetailModel(await documents.GetAsync(a, id, ct), a, await documents.LookupsAsync(a, ct: ct), await documents.FoldersAsync(a, ct))); }
        catch (BusinessException) { return NotFound(); }
    }
    [HttpGet] public async Task<IActionResult> Create(DocumentDirection direction, CancellationToken ct) { var a = await actors.GetAsync(User); DocumentService.Demand(a, $"{direction}.Create"); return View("Edit", new DocumentEditModel(new DocumentForm { Direction = direction, DepartmentId = a.DepartmentId }, await documents.LookupsAsync(a, direction, ct))); }
    [HttpGet]
    public async Task<IActionResult> Edit(Guid id, CancellationToken ct)
    {
        var a = await actors.GetAsync(User); var d = await documents.GetAsync(a, id, ct); DocumentService.Demand(a, $"{d.Direction}.Edit");
        var f = new DocumentForm { Id = d.Id, Direction = d.Direction, Subject = d.Subject, Content = d.Content, Reference = d.Reference, Organization = d.Organization, DepartmentId = d.DepartmentId, TypeId = d.TypeId, RegisterId = d.RegisterId, DocumentDate = d.DocumentDate, Urgency = d.Urgency, Access = d.Access, UrgencyEntryId = d.UrgencyEntryId, AccessEntryId = d.AccessEntryId, Tags = d.Tags, RowVersion = Convert.ToBase64String(d.RowVersion), ReceivedDate = d.Incoming?.ReceivedDate ?? d.DocumentDate, PageCount = d.Incoming?.PageCount ?? 1, Channel = d.Incoming?.Channel ?? d.Outgoing?.Channel ?? "Điện tử", ExpectedSigner = d.Outgoing?.ExpectedSigner ?? "", DateExceptionReason = d.Incoming?.DateExceptionReason ?? "", RelatedIncomingId = d.Outgoing?.RelatedIncomingId };
        return View(new DocumentEditModel(f, await documents.LookupsAsync(a, d.Direction, ct)));
    }
    [HttpPost]
    public async Task<IActionResult> Save([Bind(Prefix = "Form")] DocumentForm form, CancellationToken ct)
    {
        var a = await actors.GetAsync(User); if (ModelState.IsValid) try { var id = await documents.SaveAsync(a, form, ct); TempData["Success"] = "Đã lưu phiên bản công văn. Bạn có thể đính kèm tài liệu và tiếp tục xử lý."; return RedirectToAction(nameof(Details), new { id }); } catch (BusinessException ex) { ModelState.AddModelError("", ex.Message); }
        return View("Edit", new DocumentEditModel(form, await documents.LookupsAsync(a, form.Direction, ct)));
    }
    [HttpPost]
    public async Task<IActionResult> Action(Guid id, string operation, ActionForm form, CancellationToken ct)
    {
        if (!ModelState.IsValid) { TempData["Error"] = "Nội dung không hợp lệ hoặc quá dài."; RememberFailure(id,operation,form);return RedirectToAction(nameof(Details), new { id }); }
        try { await documents.ExecuteAsync(await actors.GetAsync(User), id, operation, form, ct); TempData.Remove("ActionNote");TempData.Remove("FailedAction"); TempData["Success"] = "Đã thực hiện: " + DocumentService.ActionLabel(operation) + "."; } catch (BusinessException ex) { TempData["Error"] = ex.Message; RememberFailure(id,operation,form); }
        return RedirectToAction(nameof(Details), new { id });
    }
    private void RememberFailure(Guid id,string operation,ActionForm form)
    {
        static string Limit(string? value,int max)=>string.IsNullOrEmpty(value)?"":value[..Math.Min(value.Length,max)];
        // Only bounded user input is stored in the encrypted TempData cookie.
        var saved=new ActionForm {Note=Limit(form.Note,2000),AssigneeId=Limit(form.AssigneeId,450),NewAssigneeId=Limit(form.NewAssigneeId,450),ApproverIds=(form.ApproverIds??[]).Take(5).Select(x=>Limit(x,450)).ToArray(),DueDate=form.DueDate,FolderId=form.FolderId,IsLead=form.IsLead,WorkId=form.WorkId,ParentWorkId=form.ParentWorkId,Progress=form.Progress,RecipientId=form.RecipientId};
        TempData["FailedAction"]=JsonSerializer.Serialize(new ActionAttempt(id,Limit(operation,64),saved));
    }
    [HttpPost]
    public async Task<IActionResult> BulkArchive(Guid[] ids, Guid folderId, CancellationToken ct)
    {
        if (ids.Length is < 1 or > 100) { TempData["Error"] = "Chọn từ 1 đến 100 hồ sơ trên trang hiện tại."; return RedirectToAction(nameof(Index)); }
        var a = await actors.GetAsync(User); var success = 0; var errors = new List<string>();
        foreach (var id in ids.Distinct()) { try { var d = await documents.GetAsync(a, id, ct); await documents.ExecuteAsync(a, id, "archive", new ActionForm { RowVersion = Convert.ToBase64String(d.RowVersion), FolderId = folderId }, ct); success++; } catch (BusinessException ex) { errors.Add(ex.Message); db.ChangeTracker.Clear(); } }
        TempData["Success"] = $"Đã lưu trữ {success} hồ sơ."; if (errors.Count > 0) TempData["Error"] = $"{errors.Count} hồ sơ chưa lưu trữ: {errors[0]}"; return RedirectToAction(nameof(Index));
    }
    public async Task<IActionResult> Print(Guid id, CancellationToken ct) { var a = await actors.GetAsync(User); return View("Details", new DocumentDetailModel(await documents.GetAsync(a, id, ct), a, await documents.LookupsAsync(a, ct: ct), await documents.FoldersAsync(a, ct))); }
}
[Authorize]
public class FilesController(AttachmentService files, ActorAccessor actors) : Controller
{
    [HttpPost, RequestSizeLimit(22 * 1024 * 1024)]
    public async Task<IActionResult> Upload(Guid documentId, string rowVersion, IFormFile? file, Guid? workId, CancellationToken ct)
    {
        var ajax=string.Equals(Request.Headers["X-Requested-With"],"XMLHttpRequest",StringComparison.OrdinalIgnoreCase);
        try
        {
            if (file == null || file.Length == 0) throw new BusinessException("Chọn tệp có nội dung.");
            await using var stream=file.OpenReadStream();
            await files.UploadAsync(await actors.GetAsync(User),documentId,rowVersion,stream,file.FileName,workId,ct);
            TempData["Success"]="Đã lưu tệp. Trạng thái quét mã độc được ghi riêng cho từng tệp.";
            // XHR must not follow a redirect that consumes TempData before the
            // browser actually navigates. Return a destination, then navigate once.
            if(ajax)return Json(new{redirectUrl=Url.Action("Details","Documents",new{id=documentId})});
        }
        catch(BusinessException ex)
        {
            if(ajax)return BadRequest(new{error=ex.Message});
            TempData["Error"]=ex.Message;
        }
        return RedirectToAction("Details", "Documents", new { id = documentId });
    }
    public async Task<IActionResult> Download(Guid id, CancellationToken ct) { try { var (f, path) = await files.ResolveAsync(await actors.GetAsync(User), id, ct); return PhysicalFile(path, f.ContentType, f.OriginalName, enableRangeProcessing: true); } catch (BusinessException) { return NotFound(); } }
    public async Task<IActionResult> Preview(Guid id, CancellationToken ct) { try { var (f, path) = await files.ResolveAsync(await actors.GetAsync(User), id, ct); if (f.ContentType is not ("application/pdf" or "image/jpeg" or "image/png")) return BadRequest("Tệp này chỉ hỗ trợ tải xuống."); Response.Headers.ContentDisposition = "inline"; return PhysicalFile(path, f.ContentType, enableRangeProcessing: true); } catch (BusinessException) { return NotFound(); } }
}
[Authorize]
public class WorkController(AppDbContext db, DocumentService documents, ActorAccessor actors) : Controller
{
    public async Task<IActionResult> Index(string tab = "waiting", int page=1,CancellationToken ct = default)
    {
        var a = await actors.GetAsync(User); var visible = documents.Visible(a).Select(d => d.Id); var q = db.WorkItems.AsNoTracking().Include(w => w.Document).Where(w => w.AssigneeId == a.Id && visible.Contains(w.DocumentId)); var now = DateTime.UtcNow;
        q = tab switch { "processing" => q.Where(w => w.Status == WorkStatus.InProgress), "submitted" => q.Where(w => w.Status == WorkStatus.Submitted), "due" => q.Where(w => w.Status != WorkStatus.Completed && w.DueUtc >= now && w.DueUtc <= now.AddHours(48)), "overdue" => q.Where(w => w.Status != WorkStatus.Completed && w.DueUtc < now), "completed" => q.Where(w => w.Status == WorkStatus.Completed), _ => q.Where(w => w.Status == WorkStatus.Waiting) };
        page=Math.Clamp(page,1,1000000);var total=await q.CountAsync(ct); return View(new WorkListModel(await q.OrderBy(w => w.DueUtc).ThenBy(w=>w.Id).Skip((page-1)*30).Take(30).ToListAsync(ct), tab,page,total));
    }
}
[Authorize]
public class NotificationsController(IDocumentService documents, ActorAccessor actors) : Controller
{
    public Task<IActionResult> Index(int page=1,CancellationToken ct=default) => HandleRequestAsync(ct, async () =>
    {
        var a = await actors.GetAsync(User);
        var counts = await documents.NotificationCountsAsync(a, ct);
        return View(new NotificationListModel(await documents.NotificationsAsync(a, ct, page), Math.Clamp(page, 1, 1000000), counts.Total, counts.Unread));
    });

    [HttpGet]
    public Task<IActionResult> Count(CancellationToken ct) => HandleRequestAsync(ct, async () =>
    {
        Response.Headers.CacheControl = "no-store";
        return Json(new { count = (await documents.NotificationCountsAsync(await actors.GetAsync(User), ct)).Unread });
    });

    [HttpPost]
    public Task<IActionResult> Read(Guid id, Guid documentId, CancellationToken ct) => HandleRequestAsync(ct, async () =>
    {
        await documents.ReadNotificationAsync(await actors.GetAsync(User), id, ct);
        return RedirectToAction("Details", "Documents", new { id = documentId });
    });

    private async Task<IActionResult> HandleRequestAsync(CancellationToken ct, Func<Task<IActionResult>> action)
    {
        if (ct.IsCancellationRequested) return CanceledRequest();
        try { return await action(); }
        // Handle an abandoned HTTP request before its exception crosses into MVC.
        // SQL timeouts and other faults still propagate, even if the client has left.
        catch (Exception ex) when (ct.IsCancellationRequested &&
            (ex is OperationCanceledException || ex is Microsoft.Data.SqlClient.SqlException { Number: 0 }))
        {
            return CanceledRequest();
        }
    }

    private IActionResult CanceledRequest()
    {
        var statusPages = HttpContext.Features.Get<Microsoft.AspNetCore.Diagnostics.IStatusCodePagesFeature>();
        if (statusPages != null) statusPages.Enabled = false;
        return StatusCode(StatusCodes.Status499ClientClosedRequest);
    }
}
[Authorize]
public class ArchiveController(IDocumentService documents, AppDbContext db, DocumentService queries, ActorAccessor actors) : Controller
{
    public async Task<IActionResult> Index(int page=1,CancellationToken ct=default)
    {
        var a=await actors.GetAsync(User);page=Math.Clamp(page,1,1000000);
        var q=db.ArchiveFolders.AsNoTracking().Where(f=>a.SchoolScope||f.DepartmentId==a.DepartmentId);
        var total=await q.CountAsync(ct);var folders=await q.Include(f=>f.Department).OrderByDescending(f=>f.Year).ThenBy(f=>f.Name).ThenBy(f=>f.Id).Skip((page-1)*12).Take(12).ToListAsync(ct);
        var folderIds=folders.Select(f=>f.Id).ToList();var visibleIds=queries.Visible(a).Select(d=>d.Id);
        var counts=await db.ArchiveLinks.AsNoTracking().Where(l=>folderIds.Contains(l.FolderId)&&visibleIds.Contains(l.DocumentId)).GroupBy(l=>l.FolderId).Select(g=>new{Id=g.Key,Count=g.Count()}).ToDictionaryAsync(x=>x.Id,x=>x.Count,ct);
        return View(new ArchiveModel(folders.Select(f=>(f,counts.GetValueOrDefault(f.Id))).ToList(),page,total));
    }
    [HttpPost] public async Task<IActionResult> Create(string name, int year, CancellationToken ct) { try { await documents.CreateFolderAsync(await actors.GetAsync(User), name, year, ct); TempData["Success"] = "Đã tạo hồ sơ lưu trữ."; } catch (BusinessException ex) { TempData["Error"] = ex.Message; } return RedirectToAction(nameof(Index)); }
}
[Authorize(Policy = "Reports.View")]
public class ReportsController(IDocumentService documents, DocumentService queries, ActorAccessor actors, AppDbContext db) : Controller
{
    public async Task<IActionResult> Index(DocumentFilter filter, CancellationToken ct) { var a = await actors.GetAsync(User); filter.Year ??= DateTime.UtcNow.AddHours(7).Year; return View(new DashboardModel(await documents.DashboardAsync(a, filter, ct), filter, await documents.LookupsAsync(a, ct: ct), a, await documents.ReportsAsync(a, filter, ct))); }
    [Authorize(Policy = "Reports.Export")]
    public async Task<IActionResult> Export(DocumentFilter filter, CancellationToken ct)
    {
        var a = await actors.GetAsync(User); var q = queries.Filter(a, filter); if (await q.CountAsync(ct) > 5000) return BadRequest("Giới hạn 5.000 dòng. Vui lòng thu hẹp bộ lọc.");
        var rows = await q.OrderBy(d => d.DocumentDate).Select(d => new DocumentRow(d.Id, d.Direction, d.Subject, d.Reference, d.OfficialNumber, d.Organization, d.Department.Name, d.Type.Name, d.DocumentDate, d.Status, d.Urgency, d.Access, d.CurrentVersion, d.UrgencyEntry != null ? d.UrgencyEntry.Name : null, d.AccessEntry != null ? d.AccessEntry.Name : null)).ToListAsync(ct);
        db.AuditLogs.Add(new() { ActorId = a.Id, Action = "Xuất Excel", EntityType = "Report", Detail = $"{rows.Count} dòng trong phạm vi quyền" }); await db.SaveChangesAsync(ct);
        return File(ExcelExporter.Export(rows, "NTU — Sổ công văn"), "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", $"So-cong-van-{DateTime.UtcNow:yyyyMMdd}.xlsx");
    }
}






