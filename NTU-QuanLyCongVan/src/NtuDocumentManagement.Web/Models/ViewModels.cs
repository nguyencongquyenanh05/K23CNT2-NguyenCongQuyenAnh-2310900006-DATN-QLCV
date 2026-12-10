using System.ComponentModel.DataAnnotations;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;
using NtuDocumentManagement.Infrastructure;

namespace NtuDocumentManagement.Web.Models;

public class LoginModel { [Required(ErrorMessage = "Nhập tên đăng nhập.")] public string UserName { get; set; } = ""; [Required(ErrorMessage = "Nhập mật khẩu."), DataType(DataType.Password)] public string Password { get; set; } = ""; public bool RememberMe { get; set; } public string? ReturnUrl { get; set; } }
public class PasswordModel { [Required] public string CurrentPassword { get; set; } = ""; [Required, MinLength(12, ErrorMessage = "Mật khẩu mới tối thiểu 12 ký tự.")] public string NewPassword { get; set; } = ""; [Compare(nameof(NewPassword), ErrorMessage = "Xác nhận mật khẩu không khớp.")] public string ConfirmPassword { get; set; } = ""; }
public record DocumentListModel(PageResult<DocumentRow> Page, DocumentFilter Filter, FormLookups Lookups, Actor Actor, string Title,List<ArchiveFolder>? Folders=null);
public record DocumentEditModel(DocumentForm Form, FormLookups Lookups);
public record DocumentDetailModel(Document Document, Actor Actor, FormLookups Lookups, List<ArchiveFolder> Folders);
public record DashboardModel(DashboardData Data, DocumentFilter Filter, FormLookups Lookups, Actor Actor, ReportData? Report = null);
public record WorkListModel(List<WorkItem> Items, string Tab,int Page=1,int Total=0);
public record ArchiveModel(List<(ArchiveFolder Folder,int Count)> Folders,int Page,int Total);
public record NotificationListModel(List<Notification> Items,int Page,int Total,int Unread);
public class UserForm { public string? Id { get; set; } [Required, StringLength(60)] public string UserName { get; set; } = ""; [Required, StringLength(180)] public string FullName { get; set; } = ""; [Required, EmailAddress] public string Email { get; set; } = ""; public Guid DepartmentId { get; set; } [Required] public string Role { get; set; } = "Staff"; public bool SchoolScope { get; set; } public bool Active { get; set; } = true; [StringLength(120)] public string Position { get; set; } = ""; public string? Password { get; set; } }
public record AdminUsersModel(List<ApplicationUser> Users, List<Department> Departments, List<(string Role, string[] Permissions)> Roles,int Page=1,int Total=0);
public record CatalogModel(List<Department> Departments, List<CatalogEntry> Entries, List<DocumentRegister> Registers);
public record ActionBox(Document Document, string Operation, FormLookups Lookups, Guid? WorkId = null, bool Note = false, bool Assignee = false, bool Due = false, bool Approvers = false, bool Folder = false, List<ArchiveFolder>? Folders = null, bool Progress = false, bool Transfer = false, Guid? RecipientId = null, bool InternalRecipient = false);
public record ActionAttempt(Guid DocumentId,string Operation,ActionForm Form);

public class ForgotPasswordModel { [Required(ErrorMessage="Nhập tên đăng nhập hoặc email."), StringLength(254)] public string UserName { get; set; } = ""; }
public class ResetPasswordModel { [Required] public string UserId { get; set; } = ""; [Required, StringLength(4096)] public string Code { get; set; } = ""; [Required, MinLength(12)] public string NewPassword { get; set; } = ""; [Required, Compare(nameof(NewPassword), ErrorMessage="Xác nhận mật khẩu không khớp.")] public string ConfirmPassword { get; set; } = ""; }
