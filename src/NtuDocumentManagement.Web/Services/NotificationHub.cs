using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.SignalR;
using NtuDocumentManagement.Application;

namespace NtuDocumentManagement.Web.Services;

[Authorize]
public class NotificationHub(ActorAccessor actors) : Hub
{
    public override async Task OnConnectedAsync() { var a = await actors.GetAsync(Context.User!); await Groups.AddToGroupAsync(Context.ConnectionId, "user:" + a.Id); await base.OnConnectedAsync(); }
}
public class NotificationPublisher(IHubContext<NotificationHub> hub, ILogger<NotificationPublisher> logger) : INotificationPublisher
{
    public async Task PublishAsync(IEnumerable<string> userIds, CancellationToken ct)
    {
        try { foreach (var id in userIds.Distinct()) await hub.Clients.Group("user:" + id).SendAsync("Changed", cancellationToken: ct); }
        catch (Exception ex) when (ex is not OperationCanceledException) { logger.LogWarning(ex, "Không thể gửi tín hiệu trực tiếp; thông báo vẫn được lưu database"); }
    }
}
