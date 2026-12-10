using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using NtuDocumentManagement.Domain;
using NtuDocumentManagement.Infrastructure;
using NtuDocumentManagement.Web.Models;
using NtuDocumentManagement.Web.Services;

namespace NtuDocumentManagement.Web.Controllers;

[Authorize]
public class AdminController(AppDbContext db, AdminService admin, ActorAccessor actors, RoleManager<ApplicationRole> roles, UserManager<ApplicationUser> users) : Controller
{
    [Authorize(Policy = "Users.Manage")]
    public async Task<IActionResult> Users(int page=1,CancellationToken ct=default)
    {
        page=Math.Clamp(page,1,1000000);var total=await db.Users.CountAsync(ct); var permissions = new List<(string, string[])>(); foreach (var r in await roles.Roles.ToListAsync(ct)) permissions.Add((r.Name!, (await roles.GetClaimsAsync(r)).Where(c => c.Type == "permission").Select(c => c.Value).ToArray())); return View(new AdminUsersModel(await db.Users.AsNoTracking().Include(u => u.Department).OrderBy(u => u.UserName).Skip((page-1)*30).Take(30).ToListAsync(ct), await db.Departments.AsNoTracking().ToListAsync(ct), permissions,page,total));
    }
    [Authorize(Policy = "Users.Manage"), HttpGet]
    public async Task<IActionResult> EditUser(string? id, CancellationToken ct)
    {
        ViewBag.Positions = await db.CatalogEntries.AsNoTracking().Where(e => e.Kind == "Position" && e.Active).OrderBy(e => e.Name).ToListAsync(ct); ViewBag.Departments = await db.Departments.AsNoTracking().Where(d => d.Active).ToListAsync(ct); if (id == null) return View(new UserForm()); var u = await users.FindByIdAsync(id); if (u == null) return NotFound(); return View(new UserForm { Id = u.Id, UserName = u.UserName!, FullName = u.FullName, Email = u.Email!, DepartmentId = u.DepartmentId, Position = u.Position, Active = u.Active, SchoolScope = u.SchoolScope, Role = (await users.GetRolesAsync(u)).FirstOrDefault() ?? "ReadOnly" });
    }
    [Authorize(Policy = "Users.Manage"), HttpPost]
    public async Task<IActionResult> EditUser(UserForm f, CancellationToken ct)
    {
        if (ModelState.IsValid) try { await admin.SaveUserAsync(await actors.GetAsync(User), f.Id, f.UserName, f.FullName, f.Email, f.DepartmentId, f.Position, f.Role, f.SchoolScope, f.Active, f.Password, ct); TempData["Success"] = "Đã lưu tài khoản. Các phiên cũ cần đăng nhập lại khi quyền hoặc mật khẩu thay đổi."; return RedirectToAction(nameof(Users)); } catch (BusinessException ex) { ModelState.AddModelError("", ex.Message); }
        ViewBag.Positions = await db.CatalogEntries.AsNoTracking().Where(e => e.Kind == "Position" && e.Active).OrderBy(e => e.Name).ToListAsync(ct); ViewBag.Departments = await db.Departments.AsNoTracking().Where(d => d.Active).ToListAsync(ct); return View(f);
    }
    [Authorize(Policy = "Users.Manage"), HttpPost] public async Task<IActionResult> Permissions(string role, string[] permissions, CancellationToken ct) { try { await admin.SetPermissionsAsync(await actors.GetAsync(User), role, permissions, ct); TempData["Success"] = "Đã cập nhật quyền vai trò."; } catch (BusinessException ex) { TempData["Error"] = ex.Message; } return RedirectToAction(nameof(Users)); }
    [Authorize(Policy = "Categories.Manage")] public async Task<IActionResult> Categories(CancellationToken ct) => View(new CatalogModel(await db.Departments.AsNoTracking().OrderBy(x => x.Name).ToListAsync(ct), await db.CatalogEntries.AsNoTracking().OrderBy(x => x.Kind).ToListAsync(ct), await db.Registers.AsNoTracking().ToListAsync(ct)));
    [Authorize(Policy = "Categories.Manage"), HttpPost] public async Task<IActionResult> Category(string kind, Guid? id, string name, bool active, Guid? parentId, DocumentDirection direction, string pattern = "{number}/NTU-HC", CancellationToken ct = default, int? behavior = null) { try { await admin.SaveCatalogAsync(await actors.GetAsync(User), kind, id, name, active, parentId, direction, pattern, ct, behavior); TempData["Success"] = "Đã lưu danh mục."; } catch (BusinessException ex) { TempData["Error"] = ex.Message; } return RedirectToAction(nameof(Categories)); }
    [Authorize(Policy = "Audit.View")] public async Task<IActionResult> Audit(int page = 1, CancellationToken ct = default) { ViewBag.Page = Math.Clamp(page,1,1000000); return View(await db.AuditLogs.AsNoTracking().OrderByDescending(a => a.CreatedUtc).Skip((Math.Clamp(page,1,1000000) - 1) * 30).Take(30).ToListAsync(ct)); }
    [Authorize(Policy = "Settings.Manage")] public async Task<IActionResult> Settings(CancellationToken ct) { ViewBag.Database = await db.Database.CanConnectAsync(ct); return View(await db.Settings.AsNoTracking().ToListAsync(ct)); }
    [Authorize(Policy = "Settings.Manage"), HttpPost]
    public async Task<IActionResult> Settings(string schoolName, int reminderHours, CancellationToken ct)
    {
        if (string.IsNullOrWhiteSpace(schoolName) || schoolName.Length > 180 || reminderHours is < 1 or > 168) { TempData["Error"] = "Tên trường tối đa 180 ký tự; nhắc hạn từ 1 đến 168 giờ."; return RedirectToAction(nameof(Settings)); }
        foreach (var (key, value) in new[] { ("SchoolName", schoolName), ("ReminderHours", reminderHours.ToString()) }) { var s = await db.Settings.FindAsync([key], ct); if (s == null) db.Settings.Add(new() { Key = key, Value = value }); else s.Value = value; }
        db.AuditLogs.Add(new() { ActorId = (await actors.GetAsync(User)).Id, Action = "Cập nhật cài đặt", EntityType = "System" }); await db.SaveChangesAsync(ct); TempData["Success"] = "Đã lưu cài đặt."; return RedirectToAction(nameof(Settings));
    }
}


