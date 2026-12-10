using System.Net;
using System.Net.Mail;
using System.Text;

namespace NtuDocumentManagement.Web.Services;

// Disabled by default. Pickup writes real .eml locally and is only available in demo Development.
public sealed class RecoveryEmailSender(IConfiguration config, IWebHostEnvironment environment, ILogger<RecoveryEmailSender> logger)
{
    public bool Enabled => config["Email:Mode"] == "Smtp" ||
        (config["Email:Mode"] == "Pickup" && environment.IsDevelopment() && config.GetValue<bool>("Demo:Enabled"));

    public string? PublicBaseUrl()
    {
        if (!Uri.TryCreate(config["Recovery:PublicBaseUrl"], UriKind.Absolute, out var uri) ||
            !string.IsNullOrEmpty(uri.UserInfo) || !string.IsNullOrEmpty(uri.Query) || !string.IsNullOrEmpty(uri.Fragment)) return null;
        if (uri.Scheme != "https" && !(environment.IsDevelopment() && uri.Scheme == "http" && uri.IsLoopback)) return null;
        return uri.AbsoluteUri.TrimEnd('/');
    }

    public async Task<bool> SendAsync(string address, string link, CancellationToken ct)
    {
        if (!Enabled) return false;
        try
        {
            using var message = new MailMessage(config["Email:From"] ?? "no-reply@ntu.invalid", address)
            {
                Subject = "NTU — Khôi phục mật khẩu",
                Body = $"Bạn đã yêu cầu khôi phục mật khẩu NTU. Mở liên kết sau trong 30 phút:\n{link}\n\nNếu không yêu cầu, hãy bỏ qua thư này. Không chia sẻ liên kết. Không có nội dung công văn trong email này.",
                BodyEncoding = Encoding.UTF8, SubjectEncoding = Encoding.UTF8
            };
            using var client = new SmtpClient();
            if (config["Email:Mode"] == "Pickup")
            {
                var directory = Path.GetFullPath(config["Email:PickupDirectory"] ?? Path.Combine(environment.ContentRootPath, "App_Data", "recovery-mail"));
                Directory.CreateDirectory(directory);
                client.DeliveryMethod = SmtpDeliveryMethod.SpecifiedPickupDirectory;
                client.PickupDirectoryLocation = directory;
            }
            else
            {
                client.Host = config["Email:Host"] ?? throw new InvalidOperationException("Missing SMTP host.");
                client.Port = config.GetValue("Email:Port", 587);
                client.EnableSsl = true;
                client.UseDefaultCredentials = false;
                if (!string.IsNullOrWhiteSpace(config["Email:User"])) client.Credentials = new NetworkCredential(config["Email:User"], config["Email:Password"]);
            }
            await client.SendMailAsync(message, ct);
            return true;
        }
        catch (Exception ex) when (ex is SmtpException or IOException or FormatException or InvalidOperationException)
        {
            // Do not include SMTP credentials, token, address or message in technical logs.
            logger.LogWarning("Không chuyển được email khôi phục. Kiểm tra cấu hình kênh email.");
            return false;
        }
    }
}
