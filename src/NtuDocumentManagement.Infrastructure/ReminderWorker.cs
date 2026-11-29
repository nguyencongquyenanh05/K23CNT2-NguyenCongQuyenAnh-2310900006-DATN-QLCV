using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public class ReminderService(AppDbContext db, INotificationPublisher publisher)
{
    public async Task<int> RunAsync(DateTime now, CancellationToken ct = default)
    {
        var day = DateOnly.FromDateTime(now.AddHours(7));
        var hours = int.TryParse(await db.Settings.Where(x => x.Key == "ReminderHours").Select(x => x.Value).FirstOrDefaultAsync(ct), out var h) ? Math.Clamp(h, 1, 168) : 48;
        var limit = now.AddHours(hours);
        var due = await db.WorkItems.Where(w => w.Status != WorkStatus.Completed && w.DueUtc <= limit && w.Document.Status != DocumentStatus.Archived && !db.Reminders.Any(r => r.WorkItemId == w.Id && r.Day == day)).OrderBy(w => w.DueUtc).Take(500).ToListAsync(ct);
        foreach (var work in due)
        {
            var kind = work.DueUtc < now ? "overdue" : "due";
            db.Reminders.Add(new ReminderDispatch { WorkItemId = work.Id, Day = day, Kind = kind });
            db.Notifications.Add(new Notification { DocumentId = work.DocumentId, UserId = work.AssigneeId, Message = kind == "overdue" ? "Công việc đã quá hạn xử lý" : "Công việc sắp đến hạn xử lý" });
        }
        await db.SaveChangesAsync(ct); if (due.Count > 0) await publisher.PublishAsync(due.Select(x => x.AssigneeId), ct); return due.Count;
    }
}
public class ReminderWorker(IServiceScopeFactory scopes, ILogger<ReminderWorker> logger) : BackgroundService
{
    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        using var timer = new PeriodicTimer(TimeSpan.FromMinutes(30));
        while (!stoppingToken.IsCancellationRequested)
        {
            try { using var scope = scopes.CreateScope(); await scope.ServiceProvider.GetRequiredService<ReminderService>().RunAsync(DateTime.UtcNow, stoppingToken); }
            catch (OperationCanceledException) when (stoppingToken.IsCancellationRequested) { break; }
            catch (Exception ex) { logger.LogError(ex, "Không thể chạy tác vụ nhắc hạn"); }
            try { if (!await timer.WaitForNextTickAsync(stoppingToken)) break; } catch (OperationCanceledException) { break; }
        }
    }
}
