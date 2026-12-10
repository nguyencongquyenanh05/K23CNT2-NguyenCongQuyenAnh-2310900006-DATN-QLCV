namespace NtuDocumentManagement.Domain;

public static class AdminLabels
{
    public static string RoleVi(this string role) => role switch {
        "SystemAdmin" => "Quản trị hệ thống", "ClericalStaff" => "Văn thư", "SchoolLeader" => "Lãnh đạo trường",
        "DepartmentLeader" => "Lãnh đạo đơn vị", "Staff" => "Cán bộ xử lý", "ReadOnly" => "Tra cứu", _ => role };
    public static string KindVi(this string kind) => kind switch {
        "DocumentType" => "Loại văn bản", "Position" => "Chức vụ", "Organization" => "Cơ quan",
        "Channel" => "Hình thức", "Tag" => "Nhãn", "Urgency" => "Độ khẩn", "AccessLevel" => "Mức truy cập", _ => kind };
    public static string PermissionVi(this string permission)
    {
        var parts = permission.Split('.');
        if (parts.Length != 2) return permission;
        var resource = parts[0] switch { "Incoming" => "công văn đến", "Outgoing" => "công văn đi", "Documents" => "hồ sơ", "Reports" => "báo cáo", "Users" => "người dùng", "Categories" => "danh mục", "Audit" => "nhật ký", "Settings" => "cài đặt", "Work" => "công việc", _ => parts[0] };
        var action = parts[1] switch { "View" => "Xem", "Create" => "Tạo", "Edit" => "Sửa", "Register" => "Đăng ký", "Assign" => "Phân công", "Submit" => "Trình duyệt", "Approve" => "Duyệt", "Issue" => "Phát hành", "Download" => "Tải tệp", "ViewRestricted" => "Xem nội dung hạn chế của", "Archive" => "Lưu trữ", "Reopen" => "Mở lại", "Export" => "Xuất", "Manage" => "Quản lý", "Process" => "Xử lý", _ => parts[1] };
        return action + " " + resource;
    }
}
