using System.ComponentModel.DataAnnotations;

namespace NtuDocumentManagement.Domain;

public enum DocumentDirection { Incoming, Outgoing }
public enum DocumentStatus { Draft, Registered, Assigned, Processing, ResultSubmitted, Completed, PendingApproval, ChangesRequested, Rejected, Approved, Issued, Recalled, Archived }
public enum WorkStatus { Waiting, InProgress, Submitted, Completed }
public enum Urgency { Normal, Urgent, Immediate }
public enum AccessLevel { Internal, Restricted }
public abstract class Entity { public Guid Id { get; set; } = Guid.NewGuid(); }
public class Department : Entity { [MaxLength(180)] public string Name { get; set; } = ""; public Guid? ParentId { get; set; } public Department? Parent { get; set; } public bool Active { get; set; } = true; }
public class CatalogEntry : Entity { public int? Behavior { get; set; } [MaxLength(40)] public string Kind { get; set; } = ""; [MaxLength(200)] public string Name { get; set; } = ""; public bool Active { get; set; } = true; }
public class DocumentRegister : Entity
{
    [MaxLength(120)] public string Name { get; set; } = "";
    public DocumentDirection Direction { get; set; }
    [MaxLength(80)] public string NumberPattern { get; set; } = "{number}/NTU-HC";
    public bool Active { get; set; } = true;
}
public class DocumentNumberCounter : Entity { public Guid RegisterId { get; set; } public DocumentRegister Register { get; set; } = null!; public int Year { get; set; } public int LastNumber { get; set; } [Timestamp] public byte[] RowVersion { get; set; } = []; }
public class Document : Entity
{
    public DocumentDirection Direction { get; set; }
    [MaxLength(500)] public string Subject { get; set; } = "";
    [MaxLength(10000)] public string Content { get; set; } = "";
    [MaxLength(120)] public string Reference { get; set; } = "";
    [MaxLength(300)] public string Organization { get; set; } = "";
    public Guid DepartmentId { get; set; }
    public Department Department { get; set; } = null!;
    public Guid TypeId { get; set; }
    public CatalogEntry Type { get; set; } = null!;
    public Guid RegisterId { get; set; }
    public DocumentRegister Register { get; set; } = null!;
    public int? Number { get; set; }
    public int? RegistrationYear { get; set; }
    [MaxLength(120)] public string OfficialNumber { get; set; } = "";
    public DateOnly DocumentDate { get; set; }
    public Guid? UrgencyEntryId { get; set; }
    public CatalogEntry? UrgencyEntry { get; set; }
    public Guid? AccessEntryId { get; set; }
    public CatalogEntry? AccessEntry { get; set; }
    public Urgency Urgency { get; set; }
    public AccessLevel Access { get; set; }
    public DocumentStatus Status { get; set; }
    public DocumentStatus? StatusBeforeArchive { get; set; }
    [MaxLength(450)] public string CreatorId { get; set; } = "";
    public DateTime CreatedUtc { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedUtc { get; set; } = DateTime.UtcNow;
    public DateTime? IssuedUtc { get; set; }
    public int CurrentVersion { get; set; } = 1;
    public int? ApprovedVersion { get; set; }
    [MaxLength(15000)] public string SearchText { get; set; } = "";
    [MaxLength(200)] public string Tags { get; set; } = "";
    [Timestamp] public byte[] RowVersion { get; set; } = [];
    public IncomingDetails? Incoming { get; set; }
    public OutgoingDetails? Outgoing { get; set; }
    public List<DocumentVersion> Versions { get; set; } = [];
    public List<WorkItem> WorkItems { get; set; } = [];
    public List<ApprovalStep> ApprovalSteps { get; set; } = [];
    public List<DocumentAttachment> Attachments { get; set; } = [];
    public List<DocumentRecipient> Recipients { get; set; } = [];
    public List<DocumentHistory> History { get; set; } = [];
    public List<DocumentComment> Comments { get; set; } = [];
}
public class IncomingDetails { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; public DateOnly ReceivedDate { get; set; } public int PageCount { get; set; } [MaxLength(100)] public string Channel { get; set; } = "Trực tiếp"; [MaxLength(500)] public string DateExceptionReason { get; set; } = ""; }
public class OutgoingDetails { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; public Guid? RelatedIncomingId { get; set; } [MaxLength(180)] public string ExpectedSigner { get; set; } = ""; [MaxLength(100)] public string Channel { get; set; } = "Điện tử"; }
public class DocumentVersion : Entity { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; public int Number { get; set; } [MaxLength(500)] public string Subject { get; set; } = ""; [MaxLength(10000)] public string Content { get; set; } = ""; public DateTime CreatedUtc { get; set; } = DateTime.UtcNow; [MaxLength(450)] public string AuthorId { get; set; } = ""; }
public class WorkItem : Entity
{
    public Guid DocumentId { get; set; }
    public Document Document { get; set; } = null!;
    public Guid? ParentId { get; set; }
    public WorkItem? Parent { get; set; }
    [MaxLength(450)] public string AssigneeId { get; set; } = "";
    [MaxLength(450)] public string AssignedById { get; set; } = "";
    [MaxLength(1000)] public string Instruction { get; set; } = "";
    public bool IsLead { get; set; }
    public WorkStatus Status { get; set; }
    public int Progress { get; set; }
    public DateTime AssignedUtc { get; set; } = DateTime.UtcNow;
    public DateTime DueUtc { get; set; }
    public DateTime? CompletedUtc { get; set; }
    [MaxLength(4000)] public string Result { get; set; } = "";
    public DateTime? RequestedDueUtc { get; set; }
    [MaxLength(1000)] public string ExtensionReason { get; set; } = "";
    [Timestamp] public byte[] RowVersion { get; set; } = [];
}
public class ApprovalStep : Entity { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; public int Version { get; set; } public int Order { get; set; } [MaxLength(450)] public string ApproverId { get; set; } = ""; public bool Approved { get; set; } public DateTime? ActedUtc { get; set; } [MaxLength(30)] public string Decision { get; set; } = ""; [MaxLength(1000)] public string Note { get; set; } = ""; }
public class DocumentRecipient : Entity { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; [MaxLength(300)] public string Name { get; set; } = ""; [MaxLength(450)] public string? UserId { get; set; } public DateTime? SentUtc { get; set; } public DateTime? ReceivedUtc { get; set; } }
public class DocumentAttachment : Entity { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; public Guid? WorkItemId { get; set; } public int Version { get; set; } [MaxLength(255)] public string OriginalName { get; set; } = ""; [MaxLength(80)] public string StorageName { get; set; } = ""; [MaxLength(120)] public string ContentType { get; set; } = ""; public long Size { get; set; } [MaxLength(64)] public string Sha256 { get; set; } = ""; [MaxLength(450)] public string UploaderId { get; set; } = ""; public DateTime CreatedUtc { get; set; } = DateTime.UtcNow; [MaxLength(50)] public string ScanStatus { get; set; } = "Chưa quét mã độc"; }
public class DocumentHistory : Entity { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; [MaxLength(450)] public string ActorId { get; set; } = ""; [MaxLength(100)] public string Action { get; set; } = ""; [MaxLength(2000)] public string Note { get; set; } = ""; public DateTime CreatedUtc { get; set; } = DateTime.UtcNow; }
public class DocumentComment : Entity { public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; [MaxLength(450)] public string AuthorId { get; set; } = ""; [MaxLength(4000)] public string Content { get; set; } = ""; public DateTime CreatedUtc { get; set; } = DateTime.UtcNow; }
public class Notification : Entity { [MaxLength(450)] public string UserId { get; set; } = ""; public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; [MaxLength(200)] public string Message { get; set; } = ""; public bool IsRead { get; set; } public DateTime CreatedUtc { get; set; } = DateTime.UtcNow; }
public class ReminderDispatch : Entity { public Guid WorkItemId { get; set; } public WorkItem WorkItem { get; set; } = null!; public DateOnly Day { get; set; } [MaxLength(20)] public string Kind { get; set; } = ""; }
public class ArchiveFolder : Entity { [MaxLength(200)] public string Name { get; set; } = ""; public int Year { get; set; } public Guid DepartmentId { get; set; } public Department Department { get; set; } = null!; }
public class ArchiveDocumentLink : Entity { public Guid FolderId { get; set; } public ArchiveFolder Folder { get; set; } = null!; public Guid DocumentId { get; set; } public Document Document { get; set; } = null!; }
public class AuditLog : Entity { [MaxLength(450)] public string ActorId { get; set; } = ""; public DateTime CreatedUtc { get; set; } = DateTime.UtcNow; [MaxLength(100)] public string Action { get; set; } = ""; [MaxLength(100)] public string EntityType { get; set; } = ""; [MaxLength(100)] public string EntityId { get; set; } = ""; [MaxLength(2000)] public string Detail { get; set; } = ""; public bool Success { get; set; } = true; [MaxLength(100)] public string CorrelationId { get; set; } = ""; }
public class SystemSetting { [Key, MaxLength(80)] public string Key { get; set; } = ""; [MaxLength(1000)] public string Value { get; set; } = ""; }
