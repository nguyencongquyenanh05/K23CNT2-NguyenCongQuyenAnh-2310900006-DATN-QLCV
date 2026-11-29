using System.Globalization;
using System.Text;

namespace NtuDocumentManagement.Domain;

public static class Permissions
{
    public static readonly string[] All = ["Incoming.View", "Incoming.Create", "Incoming.Edit", "Incoming.Register", "Incoming.Assign", "Outgoing.View", "Outgoing.Create", "Outgoing.Edit", "Outgoing.Submit", "Outgoing.Approve", "Outgoing.Issue", "Documents.Download", "Documents.ViewRestricted", "Documents.Archive", "Documents.Reopen", "Work.Process", "Reports.View", "Reports.Export", "Users.Manage", "Categories.Manage", "Audit.View", "Settings.Manage"];
    public static readonly string[] Roles = ["SystemAdmin", "ClericalStaff", "SchoolLeader", "DepartmentLeader", "Staff", "ReadOnly"];
    public static string[] ForRole(string role) => role switch
    {
        "SystemAdmin" => ["Users.Manage", "Categories.Manage", "Audit.View", "Settings.Manage"],
        "ClericalStaff" => ["Incoming.View", "Incoming.Create", "Incoming.Edit", "Incoming.Register", "Outgoing.View", "Outgoing.Issue", "Documents.Download", "Documents.Archive", "Reports.View", "Reports.Export"],
        "SchoolLeader" => ["Incoming.View", "Incoming.Assign", "Outgoing.View", "Outgoing.Create", "Outgoing.Edit", "Outgoing.Submit", "Outgoing.Approve", "Documents.Download", "Documents.ViewRestricted", "Documents.Archive", "Documents.Reopen", "Reports.View", "Reports.Export", "Work.Process"],
        "DepartmentLeader" => ["Incoming.View", "Incoming.Assign", "Outgoing.View", "Outgoing.Create", "Outgoing.Edit", "Outgoing.Submit", "Outgoing.Approve", "Documents.Download", "Documents.ViewRestricted", "Documents.Archive", "Reports.View", "Reports.Export", "Work.Process"],
        "Staff" => ["Incoming.View", "Outgoing.View", "Outgoing.Create", "Outgoing.Edit", "Outgoing.Submit", "Documents.Download", "Work.Process"],
        _ => ["Incoming.View", "Outgoing.View", "Documents.Download"]
    };
}
public static class TextSearch
{
    public static string Normalize(string text) => new(text.Normalize(NormalizationForm.FormD).Where(c => CharUnicodeInfo.GetUnicodeCategory(c) != UnicodeCategory.NonSpacingMark).Select(c => c is 'đ' or 'Đ' ? 'd' : char.ToLowerInvariant(c)).ToArray());
}
public static class Labels
{
    public static string Vi(this DocumentStatus value) => value switch { DocumentStatus.Draft => "Bản nháp", DocumentStatus.Registered => "Chờ phân công", DocumentStatus.Assigned => "Đã phân công", DocumentStatus.Processing => "Đang xử lý", DocumentStatus.ResultSubmitted => "Chờ xác nhận", DocumentStatus.Completed => "Hoàn thành", DocumentStatus.PendingApproval => "Chờ phê duyệt", DocumentStatus.ChangesRequested => "Yêu cầu chỉnh sửa", DocumentStatus.Rejected => "Từ chối", DocumentStatus.Approved => "Đã duyệt", DocumentStatus.Issued => "Đã phát hành", DocumentStatus.Recalled => "Đã thu hồi", _ => "Đã lưu trữ" };
    public static string Vi(this WorkStatus value) => value switch { WorkStatus.Waiting => "Chờ tiếp nhận", WorkStatus.InProgress => "Đang xử lý", WorkStatus.Submitted => "Chờ xác nhận", _ => "Hoàn thành" };
    public static string Vi(this Urgency value) => value switch { Urgency.Normal => "Bình thường", Urgency.Urgent => "Khẩn", _ => "Hỏa tốc" };
    public static DateTime Local(this DateTime value) => TimeZoneInfo.ConvertTimeFromUtc(DateTime.SpecifyKind(value, DateTimeKind.Utc), TimeZoneInfo.FindSystemTimeZoneById("SE Asia Standard Time"));
    public static DateTime EndOfDayUtc(DateOnly value) => DateTime.SpecifyKind(value.ToDateTime(new TimeOnly(23, 59, 59)).AddHours(-7), DateTimeKind.Utc);
}
public class BusinessException(string message) : Exception(message);
