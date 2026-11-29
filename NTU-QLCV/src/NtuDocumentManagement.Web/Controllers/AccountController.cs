using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using NtuDocumentManagement.Infrastructure;
using NtuDocumentManagement.Web.Models;

namespace NtuDocumentManagement.Web.Controllers;

public class AccountController(SignInManager<ApplicationUser> signIn, UserManager<ApplicationUser> users, AppDbContext db) : Controller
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
    public IActionResult Forgot(ForgotPasswordModel model, CancellationToken ct)
    {
        Response.Headers.CacheControl = "no-cache, no-store";
        // TODO-P60-03: token delivery and recovery email integration.
        ModelState.AddModelError("", PendingFeatures.Recovery);
        return View(model);
    }
    [AllowAnonymous, HttpGet]
    public IActionResult Reset(string userId, string code)
    {
        Response.Headers.CacheControl = "no-cache, no-store"; Response.Headers.Pragma = "no-cache"; Response.Headers["Referrer-Policy"] = "no-referrer";
        return View(new ResetPasswordModel { UserId = userId ?? "", Code = code ?? "" });
    }
    [AllowAnonymous, HttpPost, EnableRateLimiting("recovery")]
    public IActionResult Reset(ResetPasswordModel model, CancellationToken ct)
    {
        Response.Headers.CacheControl = "no-cache, no-store";
        Response.Headers["Referrer-Policy"] = "no-referrer";
        ModelState.AddModelError("", PendingFeatures.Recovery);
        return View(model);
    }
    [AllowAnonymous, HttpGet] public IActionResult Denied() { Response.StatusCode = 403; return View(); }
}
