using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using NtuDocumentManagement.Infrastructure;
using Microsoft.AspNetCore.WebUtilities;
using System.Text;
using NtuDocumentManagement.Web.Services;
using NtuDocumentManagement.Web.Models;

namespace NtuDocumentManagement.Web.Controllers;

public class AccountController(SignInManager<ApplicationUser> signIn, UserManager<ApplicationUser> users, AppDbContext db, RecoveryEmailSender recoveryEmail) : Controller
{
    [AllowAnonymous, HttpGet] public IActionResult Login(string? returnUrl) => View(new LoginModel { ReturnUrl = returnUrl });
    [AllowAnonymous, HttpPost, EnableRateLimiting("login")]
    public async Task<IActionResult> Login(LoginModel model)
    {
        if (!ModelState.IsValid) return View(model);
        var user = await users.FindByNameAsync(model.UserName) ?? await users.FindByEmailAsync(model.UserName);
        var result = user is { Active: true } ? await signIn.PasswordSignInAsync(user, model.Password, model.RememberMe, true) : Microsoft.AspNetCore.Identity.SignInResult.Failed;
        db.AuditLogs.Add(new() { ActorId = result.Succeeded ? user!.Id : "anonymous", Action = "Đăng nhập", EntityType = "Account", Success = result.Succeeded }); await db.SaveChangesAsync();
        if (result.Succeeded) return LocalRedirect(Url.IsLocalUrl(model.ReturnUrl) ? model.ReturnUrl! : "/");
        ModelState.AddModelError("", "Không thể đăng nhập. Kiểm tra thông tin hoặc thử lại sau nếu tài khoản tạm khóa."); return View(model);
    }
    [Authorize, HttpPost] public async Task<IActionResult> Logout() { await signIn.SignOutAsync(); return RedirectToAction(nameof(Login)); }
    [Authorize, HttpGet] public IActionResult Profile() => View(new PasswordModel());
    [Authorize, HttpPost]
    public async Task<IActionResult> Profile(PasswordModel model)
    {
        if (!ModelState.IsValid) return View(model); var user = await users.GetUserAsync(User); if (user == null) return Challenge();
        var result = await users.ChangePasswordAsync(user, model.CurrentPassword, model.NewPassword); if (!result.Succeeded) { ModelState.AddModelError("", "Mật khẩu hiện tại không đúng hoặc mật khẩu mới chưa đủ mạnh (chữ hoa, chữ thường, số, ký tự đặc biệt)."); return View(model); }
        await signIn.RefreshSignInAsync(user); TempData["Success"] = "Đã đổi mật khẩu."; return RedirectToAction(nameof(Profile));
    }
    [AllowAnonymous, HttpGet] public IActionResult Forgot() => View(new ForgotPasswordModel());
    [AllowAnonymous, HttpPost, EnableRateLimiting("recovery")]
    public async Task<IActionResult> Forgot(ForgotPasswordModel model, CancellationToken ct)
    {
        Response.Headers.CacheControl = "no-cache, no-store"; Response.Headers.Pragma = "no-cache";
        if (!ModelState.IsValid) return View(model);
        var user = await users.FindByNameAsync(model.UserName) ?? await users.FindByEmailAsync(model.UserName);
        var publicBase = recoveryEmail.PublicBaseUrl();
        if (user is { Active: true } && !string.IsNullOrWhiteSpace(user.Email) && recoveryEmail.Enabled && publicBase != null)
        {
            var token = await users.GeneratePasswordResetTokenAsync(user);
            var code = WebEncoders.Base64UrlEncode(Encoding.UTF8.GetBytes(token));
            var link = publicBase + "/Account/Reset?userId=" + Uri.EscapeDataString(user.Id) + "&code=" + code;
            var delivered = await recoveryEmail.SendAsync(user.Email, link, ct);
            db.AuditLogs.Add(new() { ActorId = "anonymous", Action = "Yêu cầu khôi phục mật khẩu", EntityType = "Account", EntityId = user.Id, Success = delivered });
            await db.SaveChangesAsync(ct);
        }
        TempData["Success"] = "Nếu tài khoản đủ điều kiện và email đã được cấu hình, hướng dẫn khôi phục sẽ được chuyển tới email đăng ký. Nếu không nhận được thư, hãy liên hệ quản trị viên để xác minh danh tính.";
        return RedirectToAction(nameof(Forgot));
    }
    [AllowAnonymous, HttpGet]
    public IActionResult Reset(string userId, string code)
    {
        Response.Headers.CacheControl = "no-cache, no-store"; Response.Headers.Pragma = "no-cache"; Response.Headers["Referrer-Policy"] = "no-referrer";
        return View(new ResetPasswordModel { UserId = userId ?? "", Code = code ?? "" });
    }
    [AllowAnonymous, HttpPost, EnableRateLimiting("recovery")]
    public async Task<IActionResult> Reset(ResetPasswordModel model, CancellationToken ct)
    {
        Response.Headers.CacheControl = "no-cache, no-store"; Response.Headers.Pragma = "no-cache"; Response.Headers["Referrer-Policy"] = "no-referrer";
        if (!ModelState.IsValid) return View(model);
        var user = await users.FindByIdAsync(model.UserId);
        string token;
        try { token = Encoding.UTF8.GetString(WebEncoders.Base64UrlDecode(model.Code)); }
        catch (FormatException) { token = ""; }
        var result = user is { Active: true } && token.Length > 0 ? await users.ResetPasswordAsync(user, token, model.NewPassword) : IdentityResult.Failed();
        if (!result.Succeeded) { ModelState.AddModelError("", "Không thể đặt lại mật khẩu. Liên kết không hợp lệ, đã sử dụng hoặc hết hạn; mật khẩu mới cần đủ mạnh."); return View(model); }
        db.AuditLogs.Add(new() { ActorId = user!.Id, Action = "Khôi phục mật khẩu", EntityType = "Account", EntityId = user.Id }); await db.SaveChangesAsync(ct);
        await signIn.SignOutAsync();
        TempData["Success"] = "Đã đặt lại mật khẩu. Các phiên cũ hết hiệu lực; hãy đăng nhập bằng mật khẩu mới.";
        return RedirectToAction(nameof(Login));
    }
    [AllowAnonymous, HttpGet] public IActionResult Denied() { Response.StatusCode = 403; return View(); }
}
