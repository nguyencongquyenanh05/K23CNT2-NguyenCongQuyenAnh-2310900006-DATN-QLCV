using System.Globalization;
using System.Threading.RateLimiting;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.DataProtection;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;
using NtuDocumentManagement.Infrastructure;
using NtuDocumentManagement.Web.Services;

var builder = WebApplication.CreateBuilder(args);
// Development milestone: never attach this edition to the complete project's database.
var connection = new Microsoft.Data.SqlClient.SqlConnectionStringBuilder(builder.Configuration.GetConnectionString("DefaultConnection"));
if (connection.InitialCatalog != "NtuDocumentManagement_Progress60" && !connection.InitialCatalog.StartsWith("NtuDocumentManagement_Progress60_QA_", StringComparison.Ordinal))
    throw new InvalidOperationException("Bản tiến độ phải dùng database riêng NtuDocumentManagement_Progress60. Không dùng database của bản F.");
builder.Configuration["Storage:Root"] ??= Path.Combine(builder.Environment.ContentRootPath, "App_Data", "attachments");
builder.Services.AddAntiforgery(o => o.Cookie.Name = ".NtuDms.Progress60.Antiforgery");
builder.Services.Configure<CookieTempDataProviderOptions>(o => o.Cookie.Name = ".NtuDms.Progress60.TempData");
if (builder.Configuration["Database:Provider"] is not (null or "SqlServer")) throw new InvalidOperationException("Bản bàn giao này chỉ hỗ trợ SQL Server; MySQL chưa triển khai.");
builder.Services.AddDbContext<AppDbContext>(o => o.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));
builder.Services.AddIdentity<ApplicationUser, ApplicationRole>(o => { o.Password.RequiredLength = 12; o.Lockout.DefaultLockoutTimeSpan = TimeSpan.FromMinutes(15); o.Lockout.MaxFailedAccessAttempts = 5; o.User.RequireUniqueEmail = true; }).AddEntityFrameworkStores<AppDbContext>().AddDefaultTokenProviders();
builder.Services.Configure<DataProtectionTokenProviderOptions>(o => o.TokenLifespan = TimeSpan.FromMinutes(30));
builder.Services.AddScoped<RecoveryEmailSender>();
builder.Services.Configure<SecurityStampValidatorOptions>(o => o.ValidationInterval = TimeSpan.Zero);
builder.Services.ConfigureApplicationCookie(o => { o.Cookie.Name = ".NtuDms.Progress60.Auth"; o.LoginPath = "/Account/Login"; o.AccessDeniedPath = "/Account/Denied"; o.Cookie.HttpOnly = true; o.Cookie.SameSite = SameSiteMode.Lax; o.Cookie.SecurePolicy = builder.Environment.IsDevelopment() ? CookieSecurePolicy.SameAsRequest : CookieSecurePolicy.Always; o.ExpireTimeSpan = TimeSpan.FromHours(8); o.Events.OnValidatePrincipal = async context => { await SecurityStampValidator.ValidatePrincipalAsync(context); if (context.Principal?.Identity?.IsAuthenticated == true) { var manager = context.HttpContext.RequestServices.GetRequiredService<UserManager<ApplicationUser>>(); var user = await manager.GetUserAsync(context.Principal); if (user is null || !user.Active || await manager.IsLockedOutAsync(user)) { context.RejectPrincipal(); await context.HttpContext.SignOutAsync(IdentityConstants.ApplicationScheme); } } }; });
builder.Services.AddAuthorization(o => { foreach (var p in Permissions.All) o.AddPolicy(p, policy => policy.RequireClaim("permission", p)); });
builder.Services.AddControllersWithViews(o => { o.SuppressImplicitRequiredAttributeForNonNullableReferenceTypes = true; o.Filters.Add(new AutoValidateAntiforgeryTokenAttribute()); o.Filters.Add<BusinessExceptionFilter>(); o.ModelMetadataDetailsProviders.Add(new VietnameseValidation()); o.ModelBindingMessageProvider.SetAttemptedValueIsInvalidAccessor((value, field) => "Giá trị không hợp lệ cho trường này."); o.ModelBindingMessageProvider.SetValueMustNotBeNullAccessor(field => "Trường này là bắt buộc."); }).AddViewLocalization();
builder.Services.AddSignalR(o => { o.MaximumReceiveMessageSize = 4096; o.EnableDetailedErrors = false; });
builder.Services.AddScoped<SchoolInfo>(); builder.Services.AddScoped<ActorAccessor>(); builder.Services.AddScoped<DocumentService>(); builder.Services.AddScoped<IDocumentService>(sp => sp.GetRequiredService<DocumentService>()); builder.Services.AddScoped<AttachmentService>(); builder.Services.AddScoped<AdminService>(); builder.Services.AddScoped<ReminderService>();
builder.Services.AddSingleton<INotificationPublisher, NotificationPublisher>(); builder.Services.AddSingleton<IFileScanner, NoFileScanner>(); builder.Services.AddHostedService<ReminderWorker>();
builder.Services.AddRateLimiter(o => { o.RejectionStatusCode = 429; o.AddPolicy("recovery", context => RateLimitPartition.GetFixedWindowLimiter(context.Connection.RemoteIpAddress?.ToString() ?? "unknown", _ => new FixedWindowRateLimiterOptions { PermitLimit = 6, Window = TimeSpan.FromMinutes(1), QueueLimit = 0 })); o.AddPolicy("login", context => RateLimitPartition.GetFixedWindowLimiter(context.Connection.RemoteIpAddress?.ToString() ?? "unknown", _ => new FixedWindowRateLimiterOptions { PermitLimit = 12, Window = TimeSpan.FromMinutes(1), QueueLimit = 0 })); });
var keys = builder.Configuration["DataProtection:KeyPath"] ?? Path.Combine(builder.Environment.ContentRootPath, "App_Data", "keys"); Directory.CreateDirectory(keys); var protection = builder.Services.AddDataProtection().PersistKeysToFileSystem(new DirectoryInfo(keys)).SetApplicationName("NtuDocumentManagement.Progress60"); if (OperatingSystem.IsWindows()) protection.ProtectKeysWithDpapi();
var app = builder.Build();
CultureInfo.DefaultThreadCurrentCulture = CultureInfo.GetCultureInfo("vi-VN"); CultureInfo.DefaultThreadCurrentUICulture = CultureInfo.GetCultureInfo("vi-VN");
app.UseExceptionHandler("/Home/Error");
// A browser leaving a page may cancel SQL I/O. Do not turn a disconnected request into an application failure.
app.Use(async (context, next) => {
    try { await next(); }
    catch (Exception ex) when (context.RequestAborted.IsCancellationRequested &&
        (ex is OperationCanceledException || ex is Microsoft.Data.SqlClient.SqlException { Number: 0 }))
    { if (!context.Response.HasStarted) context.Response.StatusCode = 499; }
});
if (!app.Environment.IsDevelopment()) { app.UseHsts(); app.UseHttpsRedirection(); }
app.Use(async (context, next) => { context.Response.Headers.XContentTypeOptions = "nosniff"; context.Response.Headers.XFrameOptions = "SAMEORIGIN"; context.Response.Headers["Referrer-Policy"] = "same-origin"; context.Response.Headers["Content-Security-Policy"] = "default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self'; connect-src 'self' ws: wss:; frame-src 'self'; object-src 'none'; base-uri 'self'; form-action 'self'; frame-ancestors 'self'";  await next(); });
app.UseStatusCodePagesWithReExecute("/Home/Status", "?code={0}"); app.UseStaticFiles(); app.UseRouting(); app.UseRateLimiter(); app.UseAuthentication();
app.Use(async (context,next)=>{if(context.User.Identity?.IsAuthenticated==true){context.Response.Headers.CacheControl="no-cache, no-store";context.Response.Headers.Pragma="no-cache";}await next();});
app.UseAuthorization();
app.MapHub<NotificationHub>("/hubs/notifications"); app.MapControllerRoute("default", "{controller=Home}/{action=Index}/{id?}");
using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    if (builder.Configuration.GetValue<bool>("Database:MigrateOnStartup")) await db.Database.MigrateAsync();
    if (builder.Configuration.GetValue<bool>("Bootstrap:Enabled")) await ProductionBootstrap.RunAsync(db, scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>(), scope.ServiceProvider.GetRequiredService<RoleManager<ApplicationRole>>(), builder.Configuration);
    if (builder.Configuration.GetValue<bool>("Demo:Enabled")) { if (!app.Environment.IsDevelopment()) throw new InvalidOperationException("Không cho phép bật seed demo ngoài Development."); await SeedData.InitializeAsync(db, scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>(), scope.ServiceProvider.GetRequiredService<RoleManager<ApplicationRole>>(), builder.Configuration); }
}
await app.RunAsync();
public partial class Program { }





