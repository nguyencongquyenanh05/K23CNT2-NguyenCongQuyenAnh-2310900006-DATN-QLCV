using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

// Explicit development boundaries. There is no completed implementation behind a flag.
public static class PendingFeatures
{
    public static BusinessException OutgoingWorkflow() => new("Quy trình duyệt, phát hành và lưu trữ công văn đi đang được xây dựng trong bản tiến độ 60%. Hiện có thể tạo, sửa và xem bản nháp.");
    public const string RolePermissions = "Tùy chỉnh quyền cho từng vai trò đang được xây dựng trong bản tiến độ 60%. Hệ thống đang dùng bộ quyền mặc định.";
    public const string Recovery = "Khôi phục mật khẩu qua email đang được xây dựng trong bản tiến độ 60%. Liên hệ quản trị viên để đặt lại mật khẩu.";
    public const string Export = "Xuất báo cáo Excel đang được xây dựng trong bản tiến độ 60%. Bạn vẫn có thể xem thống kê trên màn hình.";
}
