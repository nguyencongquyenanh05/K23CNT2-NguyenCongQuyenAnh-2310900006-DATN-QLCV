using System.ComponentModel.DataAnnotations;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Application;

public record Actor(string Id, Guid DepartmentId, bool SchoolScope, IReadOnlySet<string> Permissions)
{
    public bool Can(string permission) => Permissions.Contains(permission);
}
public class DocumentForm
{
    public Guid? Id { get; set; }
    public DocumentDirection Direction { get; set; }
    [Required(ErrorMessage = "Nhập trích yếu."), StringLength(500)] public string Subject { get; set; } = "";
    [StringLength(10000)] public string Content { get; set; } = "";
    [StringLength(120)] public string Reference { get; set; } = "";
    [Required(ErrorMessage = "Nhập cơ quan gửi / nơi nhận."), StringLength(300)] public string Organization { get; set; } = "";
    public Guid DepartmentId { get; set; }
    public Guid RegisterId { get; set; }
    public Guid TypeId { get; set; }
    public DateOnly DocumentDate { get; set; } = DateOnly.FromDateTime(DateTime.UtcNow.AddHours(7));
    public DateOnly ReceivedDate { get; set; } = DateOnly.FromDateTime(DateTime.UtcNow.AddHours(7));
    [Range(1, 100000)] public int PageCount { get; set; } = 1;
    [StringLength(100)] public string Channel { get; set; } = "Điện tử";
    [StringLength(500)] public string DateExceptionReason { get; set; } = "";
    [StringLength(180)] public string ExpectedSigner { get; set; } = "";
    public Guid? RelatedIncomingId { get; set; }
    public Guid? UrgencyEntryId { get; set; }
    public Guid? AccessEntryId { get; set; }
    public Urgency Urgency { get; set; }
    public AccessLevel Access { get; set; }
    [StringLength(200)] public string Tags { get; set; } = "";
    public string RowVersion { get; set; } = "";
}
public class DocumentFilter
{
    public Guid? UrgencyEntryId { get; set; }
    public Guid? AccessEntryId { get; set; }
    public DocumentDirection? Direction { get; set; }
    public string? Q { get; set; }
    public DocumentStatus? Status { get; set; }
    public Guid? DepartmentId { get; set; }
    public Guid? TypeId { get; set; }
    public Guid? FolderId { get; set; }
    public Urgency? Urgency { get; set; }
    public AccessLevel? Access { get; set; }
    public DateOnly? From { get; set; }
    public DateOnly? To { get; set; }
    public int? Year { get; set; }
    public bool Overdue { get; set; }
    public bool HasOpenWork { get; set; }
    public string? AssigneeId { get; set; }
    public bool PendingMine { get; set; }
    public bool Archived { get; set; }
    public string Sort { get; set; } = "date";
    public int Page { get; set; } = 1;
    public int PageSize { get; set; } = 15;
}
public record DocumentRow(Guid Id, DocumentDirection Direction, string Subject, string Reference, string OfficialNumber, string Organization, string Department, string Type, DateOnly DocumentDate, DocumentStatus Status, Urgency Urgency, AccessLevel Access, int Version, string? UrgencyName = null, string? AccessName = null);
public record PageResult<T>(IReadOnlyList<T> Items, int Total, int Page, int PageSize);
public record Lookup(Guid Id, string Name);
public record UserLookup(string Id, string Name, Guid DepartmentId, bool CanApprove = false, bool CanProcess = false, bool CanRestricted = false, bool SchoolScope = false);
public record FormLookups(List<Lookup> Departments, List<Lookup> Types, List<Lookup> Registers, List<UserLookup> Users)
{
    public List<CatalogEntry> Catalogs { get; init; } = [];
}
public record DashboardData(int Incoming, int Outgoing, int Waiting, int Overdue, int Approvals, List<int> Months, List<int> IncomingCounts, List<int> OutgoingCounts, Dictionary<string, int> StatusCounts, List<WorkItem> DueItems, List<DocumentHistory> Recent);
public record CountMetric(string Name, int Incoming, int Outgoing);
public record WorkMetric(string Name, int Completed, int OnTime, int Overdue, int Waiting, double AverageHours);
public record ReportData(List<CountMetric> Departments, List<CountMetric> Types, List<WorkMetric> Staff);
public class ActionForm
{
    public string RowVersion { get; set; } = "";
    [StringLength(2000)] public string Note { get; set; } = "";
    public string? AssigneeId { get; set; }
    public string[] ApproverIds { get; set; } = [];
    public DateOnly? DueDate { get; set; }
    public Guid? FolderId { get; set; }
    public bool IsLead { get; set; } = true;
    public Guid? WorkId { get; set; }
    public Guid? ParentWorkId { get; set; }
    [Range(0, 100)] public int Progress { get; set; }
    public string? NewAssigneeId { get; set; }
    public Guid? RecipientId { get; set; }
}
public interface IDocumentService
{
    Task<PageResult<DocumentRow>> ListAsync(Actor actor, DocumentFilter filter, CancellationToken ct = default);
    Task<Document> GetAsync(Actor actor, Guid id, CancellationToken ct = default);
    Task<Guid> SaveAsync(Actor actor, DocumentForm form, CancellationToken ct = default);
    Task ExecuteAsync(Actor actor, Guid id, string action, ActionForm form, CancellationToken ct = default);
    Task<FormLookups> LookupsAsync(Actor actor, DocumentDirection? direction = null, CancellationToken ct = default);
    Task<DashboardData> DashboardAsync(Actor actor, DocumentFilter filter, CancellationToken ct = default);
    Task<ReportData> ReportsAsync(Actor actor, DocumentFilter filter, CancellationToken ct = default);
    Task<List<Notification>> NotificationsAsync(Actor actor, CancellationToken ct = default,int page=1);
    Task<(int Total,int Unread)> NotificationCountsAsync(Actor actor,CancellationToken ct=default);
    Task ReadNotificationAsync(Actor actor, Guid id, CancellationToken ct = default);
    Task<List<ArchiveFolder>> FoldersAsync(Actor actor, CancellationToken ct = default);
    Task<Guid> CreateFolderAsync(Actor actor, string name, int year, CancellationToken ct = default);
}
public interface INotificationPublisher { Task PublishAsync(IEnumerable<string> userIds, CancellationToken ct); }
public interface IFileScanner { Task ScanAsync(string path, CancellationToken ct); }
