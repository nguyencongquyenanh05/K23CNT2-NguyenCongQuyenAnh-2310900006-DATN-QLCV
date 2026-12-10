using System.Security.Claims;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public class AdminService(AppDbContext db, UserManager<ApplicationUser> users, RoleManager<ApplicationRole> roles)
{
    public async Task SaveUserAsync(Actor a, string? id, string userName, string fullName, string email, Guid departmentId, string position, string role, bool schoolScope, bool active, string? password, CancellationToken ct)
    {
        position ??= "";
        DocumentService.Demand(a, "Users.Manage"); if (!Permissions.Roles.Contains(role) || !await db.Departments.AnyAsync(x => x.Id == departmentId && x.Active, ct)) throw new BusinessException("Vai trò hoặc đơn vị không hợp lệ.");
        var u = id == null ? new ApplicationUser() : await users.FindByIdAsync(id) ?? throw new BusinessException("Người dùng không tồn tại.");
        if (u.Id == a.Id && (!active || role != "SystemAdmin")) throw new BusinessException("Không được tự khóa hoặc gỡ quyền quản trị của mình.");
        if (!string.IsNullOrWhiteSpace(position) && position != u.Position && !await db.CatalogEntries.AnyAsync(e=>e.Kind=="Position"&&e.Active&&e.Name==position,ct)) throw new BusinessException("Chức vụ không khả dụng. Hãy chọn trong danh mục đang sử dụng.");
        await using var tx = await db.Database.BeginTransactionAsync(ct); await AdminMutationLock.AcquireAsync(db,ct);
        u.UserName = userName; u.FullName = fullName; u.Email = email; u.DepartmentId = departmentId; u.Position = position; u.SchoolScope = schoolScope; u.Active = active;
        Check(id == null ? await users.CreateAsync(u, password ?? "") : await users.UpdateAsync(u));
        if (id != null) { var old = await users.GetRolesAsync(u); Check(await users.RemoveFromRolesAsync(u, old)); if (!string.IsNullOrWhiteSpace(password)) { var token = await users.GeneratePasswordResetTokenAsync(u); Check(await users.ResetPasswordAsync(u, token, password)); } }
        Check(await users.AddToRoleAsync(u, role)); Check(await users.UpdateSecurityStampAsync(u));
        await EnsureAvailableManagerAsync(ct);
        db.AuditLogs.Add(new() { ActorId = a.Id, Action = id == null ? "Tạo tài khoản" : "Cập nhật tài khoản / quyền", EntityType = "User", EntityId = u.Id, Detail = $"Vai trò {role}; hoạt động {active}" }); await db.SaveChangesAsync(ct); await tx.CommitAsync(ct);
    }
    public async Task SetPermissionsAsync(Actor a, string roleName, string[] permissions, CancellationToken ct)
    {
        DocumentService.Demand(a, "Users.Manage"); if (permissions.Any(p => !Permissions.All.Contains(p))) throw new BusinessException("Quyền không hợp lệ."); if (roleName == "SystemAdmin" && !permissions.Contains("Users.Manage")) throw new BusinessException("Vai trò quản trị phải giữ quyền quản lý người dùng.");
        var role = await roles.FindByNameAsync(roleName) ?? throw new BusinessException("Vai trò không tồn tại."); await using var tx = await db.Database.BeginTransactionAsync(ct); await AdminMutationLock.AcquireAsync(db,ct);
        foreach (var claim in await roles.GetClaimsAsync(role)) if (claim.Type == "permission") Check(await roles.RemoveClaimAsync(role, claim)); foreach (var p in permissions.Distinct()) Check(await roles.AddClaimAsync(role, new Claim("permission", p)));
        foreach (var u in await users.GetUsersInRoleAsync(roleName)) Check(await users.UpdateSecurityStampAsync(u));
        await EnsureAvailableManagerAsync(ct);
        db.AuditLogs.Add(new() { ActorId = a.Id, Action = "Cập nhật quyền vai trò", EntityType = "Role", EntityId = role.Id, Detail = string.Join(",", permissions) }); await db.SaveChangesAsync(ct); await tx.CommitAsync(ct);
    }
    public async Task SaveCatalogAsync(Actor a, string kind, Guid? id, string name, bool active, Guid? parentId, DocumentDirection direction, string pattern, CancellationToken ct, int? behavior = null)
    {
        pattern ??= "";
        DocumentService.Demand(a, "Categories.Manage"); if (string.IsNullOrWhiteSpace(name) || name.Length > 180) throw new BusinessException("Tên danh mục bắt buộc, tối đa 180 ký tự.");
        if(kind=="Register" && name.Length>120)throw new BusinessException("Tên sổ tối đa 120 ký tự.");
        if (kind == "Department") { var d = id.HasValue ? await db.Departments.FindAsync([id], ct) ?? throw new BusinessException("Đơn vị không tồn tại.") : new Department(); if (parentId == d.Id) throw new BusinessException("Đơn vị không thể là cha của chính mình."); var current = parentId; var seen = new HashSet<Guid> { d.Id }; while (current.HasValue) { if (!seen.Add(current.Value)) throw new BusinessException("Cây đơn vị có vòng lặp."); var parent = await db.Departments.FindAsync([current], ct) ?? throw new BusinessException("Đơn vị cha không tồn tại."); current = parent.ParentId; } d.Name = name; d.Active = active; d.ParentId = parentId; if (!id.HasValue) db.Add(d); }
        else if (kind == "Register") { if (pattern.Length > 80 || !pattern.Contains("{number}") || !Enum.IsDefined(direction)) throw new BusinessException("Mẫu số phải chứa {number}, tối đa 80 ký tự."); var r = id.HasValue ? await db.Registers.FindAsync([id], ct) ?? throw new BusinessException("Sổ không tồn tại.") : new DocumentRegister(); if (id.HasValue && r.Direction != direction && await db.Documents.AnyAsync(d => d.RegisterId == id, ct)) throw new BusinessException("Không đổi luồng của sổ đã có văn bản."); r.Name = name; r.Active = active; r.Direction = direction; r.NumberPattern = pattern; if (!id.HasValue) db.Add(r); }
        else { if (kind is not ("DocumentType" or "Position" or "Organization" or "Channel" or "Tag" or "Urgency" or "AccessLevel")) throw new BusinessException("Loại danh mục không hợp lệ."); var e = id.HasValue ? await db.CatalogEntries.FindAsync([id], ct) ?? throw new BusinessException("Danh mục không tồn tại.") : new CatalogEntry { Kind = kind }; if (e.Kind != kind) throw new BusinessException("Không đổi loại danh mục."); if (kind is "Urgency" or "AccessLevel") {
            if (!behavior.HasValue || behavior < 0 || behavior > (kind == "Urgency" ? 2 : 1)) throw new BusinessException("Chọn quy tắc nghiệp vụ hợp lệ.");
            if (id.HasValue && e.Behavior != behavior && await db.Documents.AnyAsync(d => d.UrgencyEntryId == id || d.AccessEntryId == id, ct)) throw new BusinessException("Danh mục đã được sử dụng: hãy tạo mục mới để đổi quy tắc, giữ lịch sử và quyền truy cập.");
            e.Behavior = behavior;
        }
        var limit = kind is "Channel" ? 100 : kind is "Position" ? 120 : 180;
        if (name.Length > limit) throw new BusinessException($"Tên danh mục này tối đa {limit} ký tự.");
        e.Name = name.Trim(); e.Active = active; if (!id.HasValue) db.Add(e); }
        db.AuditLogs.Add(new() { ActorId = a.Id, Action = "Cập nhật danh mục", EntityType = kind, EntityId = id?.ToString() ?? "new" }); await db.SaveChangesAsync(ct);
    }
    private async Task EnsureAvailableManagerAsync(CancellationToken ct)
    {
        var now = DateTimeOffset.UtcNow;
        if (!await db.Users.AnyAsync(u => u.Active && (!u.LockoutEnd.HasValue || u.LockoutEnd <= now) &&
            db.UserRoles.Any(ur => ur.UserId == u.Id && db.RoleClaims.Any(c => c.RoleId == ur.RoleId && c.ClaimType == "permission" && c.ClaimValue == "Users.Manage")), ct))
            throw new BusinessException("Phải giữ ít nhất một tài khoản đang hoạt động, không bị khóa và có quyền quản lý người dùng. Thay đổi chưa được lưu.");
    }
    private static void Check(IdentityResult result) { if (!result.Succeeded) throw new BusinessException("Không thể lưu tài khoản/quyền: " + string.Join("; ", result.Errors.Select(e => e.Code)) + ". Mật khẩu cần tối thiểu 12 ký tự, chữ hoa, chữ thường, số và ký tự đặc biệt."); }
}
