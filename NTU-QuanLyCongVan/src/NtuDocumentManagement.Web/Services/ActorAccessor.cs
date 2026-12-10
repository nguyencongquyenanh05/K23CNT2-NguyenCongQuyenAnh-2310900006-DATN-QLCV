using System.Security.Claims;
using Microsoft.AspNetCore.Identity;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;
using NtuDocumentManagement.Infrastructure;

namespace NtuDocumentManagement.Web.Services;

public class ActorAccessor(UserManager<ApplicationUser> users, RoleManager<ApplicationRole> roles)
{
    public async Task<Actor> GetAsync(ClaimsPrincipal principal)
    {
        var user = await users.GetUserAsync(principal) ?? throw new BusinessException("Phiên đăng nhập không hợp lệ.");
        if (!user.Active || await users.IsLockedOutAsync(user)) throw new BusinessException("Tài khoản đang bị khóa.");
        var permissions = new HashSet<string>();
        foreach (var name in await users.GetRolesAsync(user)) { var role = await roles.FindByNameAsync(name); if (role != null) foreach (var c in await roles.GetClaimsAsync(role)) if (c.Type == "permission") permissions.Add(c.Value); }
        return new(user.Id, user.DepartmentId, user.SchoolScope, permissions);
    }
}
