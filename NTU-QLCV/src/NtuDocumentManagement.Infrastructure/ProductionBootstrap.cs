using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public static class ProductionBootstrap
{
    public static async Task RunAsync(AppDbContext db, UserManager<ApplicationUser> users, RoleManager<ApplicationRole> roles, IConfiguration config)
    {
        if (await db.Users.AnyAsync()) throw new InvalidOperationException("Bootstrap chỉ được chạy trên database chưa có người dùng. Tắt Bootstrap:Enabled sau lần đầu.");
        var name = config["Bootstrap:UserName"] ?? throw new InvalidOperationException("Thiếu Bootstrap:UserName."); var email = config["Bootstrap:Email"] ?? throw new InvalidOperationException("Thiếu Bootstrap:Email."); var password = config["Bootstrap:Password"] ?? throw new InvalidOperationException("Thiếu Bootstrap:Password. Dùng biến môi trường hoặc secret store.");
        await SeedData.EnsureRolesAsync(roles); await using var tx = await db.Database.BeginTransactionAsync(); var department = new Department { Name = "Quản trị hệ thống" }; db.Add(department); await db.SaveChangesAsync();
        var user = new ApplicationUser { UserName = name, Email = email, FullName = "Quản trị viên hệ thống", DepartmentId = department.Id, SchoolScope = true, EmailConfirmed = true }; var result = await users.CreateAsync(user, password); if (!result.Succeeded) throw new InvalidOperationException("Không thể tạo tài khoản: " + string.Join("; ", result.Errors.Select(e => e.Code))); result = await users.AddToRoleAsync(user, "SystemAdmin"); if (!result.Succeeded) throw new InvalidOperationException("Không thể gán vai trò quản trị."); db.Settings.Add(new SystemSetting { Key = "SchoolName", Value = "Trường Đại học Nguyễn Trãi" }); db.Settings.Add(new SystemSetting { Key = "ReminderHours", Value = "48" }); db.AuditLogs.Add(new() { ActorId = user.Id, Action = "Khởi tạo quản trị viên", EntityType = "System" }); await db.SaveChangesAsync(); await tx.CommitAsync();
    }
}
