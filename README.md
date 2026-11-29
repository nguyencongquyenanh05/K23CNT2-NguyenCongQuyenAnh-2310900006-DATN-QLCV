# NTU DMS — bản phát triển khoảng 60%

Bản riêng ở ổ D, phát triển từ giao diện của bản F. Con số 60% là mốc phạm vi chức năng ước lượng, không phải kết quả đo hoặc xác nhận đã hoàn thiện 60% mọi yêu cầu. Đây không phải bản hoàn thiện dùng vận hành thật.

## Mở và chạy

1. Cần .NET SDK 10.0.402 trở lên trong nhánh 10.0 và SQL Server Express đang chạy ở `.\SQLEXPRESS`.
2. Mở `NtuDocumentManagement.sln` bằng Visual Studio. Chọn `NtuDocumentManagement.Web` → **Set as Startup Project**, nhấn **F5**. Trình duyệt mở `http://localhost:5096`.
3. Hoặc nhấp đúp `CHAY-DEMO.cmd` trong thư mục này. Sau khi thấy ứng dụng đã chạy, mở địa chỉ trên. Chỉ dùng một cách chạy tại một thời điểm để tránh trùng cổng.
4. Lần chạy đầu tự tạo database `NtuDocumentManagement_Progress60`, cấu trúc bảng, 12 tài khoản và 70 công văn giả lập. Tài khoản Windows cần quyền tạo database trên SQLEXPRESS. Không cần nhập file SQL từ bản F.
5. Khi chuyển máy, sửa tên máy chủ trong `src/NtuDocumentManagement.Web/appsettings.json` nếu cần; giữ tên database riêng của bản này. Không dùng database của bản F. Bản này có kiểm tra tên database để tránh ghi nhầm.

Mật khẩu ban đầu của 12 tài khoản demo: **qa1234**. Tài khoản: `admin`, `vanthu`, `lanhdao`, `truongcntt`, `canbocntt`, `tracuu`, `truongdaotao`, `canbodaotao`, `truongctsv`, `canboctsv`, `truongtaichinh`, `canbotaichinh`. Mật khẩu demo chỉ được khởi tạo lần đầu; khởi động lại không đặt lại mật khẩu. Tài khoản mới và đổi mật khẩu vẫn yêu cầu mật khẩu mạnh.

## Phạm vi của mốc tiến độ

| Nhóm | Trạng thái |
| --- | --- |
| Giao diện, trang, menu, biểu mẫu, CSS/JS, footer | Giữ nguyên mã giao diện từ bản F |
| Đăng nhập, đăng xuất, đổi mật khẩu, phân quyền mặc định, phạm vi đơn vị | Đã triển khai |
| Quản lý tài khoản, gán vai trò có sẵn, danh mục | Đã triển khai |
| Công văn đến | Đã triển khai đầy đủ: nháp, tệp, đăng ký, phân công và công việc con, tiếp nhận, tiến độ, chuyển người, gia hạn, kết quả, bổ sung, xác nhận, lưu trữ và mở lại theo quyền |
| Công văn đi | Đã triển khai tạo/xem/sửa bản nháp, phiên bản, tệp và bình luận |
| Tra cứu, tổng quan, thống kê trên màn hình, lịch sử, thông báo công văn đến | Đã triển khai |
| Duyệt nhiều cấp, trả lại/từ chối, cấp số/phát hành, quản lý gửi/nhận, thu hồi/lưu trữ công văn đi | Đang xây dựng — TODO-P60-01 |
| Tùy chỉnh bộ quyền cho từng vai trò | Đang xây dựng — TODO-P60-02; gán vai trò mặc định cho người dùng vẫn hoạt động |
| Khôi phục mật khẩu qua email | Đang xây dựng — TODO-P60-03; quản trị viên vẫn có thể đặt lại mật khẩu |
| Xuất báo cáo Excel | Đang xây dựng — TODO-P60-04 |

Các nút của phần đang xây dựng vẫn giữ nguyên thiết kế; khi sử dụng sẽ hiện thông báo và không thay đổi dữ liệu. Mã xử lý hoàn chỉnh của các phần này đã được thay bằng điểm chờ triển khai, không dùng cờ để che chức năng hoàn thiện. Sơ đồ bảng và mô hình dữ liệu vẫn giữ để phát triển tiếp. 30 công văn đi mẫu đều ở trạng thái bản nháp.

## Thử luồng công văn đến

`vanthu`: tạo công văn đến thuộc Khoa CNTT, tải PDF, đăng ký vào sổ → `truongcntt`: phân công `canbocntt`, đặt hạn xử lý → `canbocntt`: tiếp nhận, cập nhật tiến độ, tải tệp kết quả, nộp kết quả → `truongcntt`: yêu cầu bổ sung nếu cần, xác nhận, lưu vào hồ sơ cùng đơn vị. Dùng các cửa sổ riêng tư hoặc đăng xuất khi đổi tài khoản.

Database, cookie đăng nhập, khóa bảo vệ dữ liệu, tệp đính kèm và cổng chạy đều riêng. Tệp và khóa nằm trong `src/NtuDocumentManagement.Web/App_Data`; không xóa nếu cần giữ tệp đã tải. Bản F và bản C không bị chỉnh sửa.

## Kiểm chứng ngày 26/11/2026

- Build Release đạt: 0 lỗi, 0 cảnh báo. Cách chạy qua `Start-Demo.ps1` cũng đã khởi động được và trả trang đăng nhập HTTP 200.
- Đăng nhập thực tế bằng `qa1234` đạt với cả 12 tài khoản; đối chiếu 47 tệp giao diện với bản F không có khác biệt.
- Trình duyệt Edge: tạo công văn đến, kiểm tra ngày, tải/tải xuống tệp, đăng ký, phân công, tiếp nhận, tiến độ, từ chối/duyệt gia hạn, tệp kết quả, yêu cầu bổ sung, xác nhận, lưu trữ, mở lại; đều đạt.
- Đã thử chuyển người xử lý khác đơn vị bằng tài khoản lãnh đạo toàn trường và công việc cha/con/cháu ba cấp. Không thể nộp kết quả cha khi việc con chưa xong; biểu mẫu cũ bị từ chối khi hồ sơ đã thay đổi.
- Đã kiểm tra chặn truy cập hồ sơ ngoài đơn vị, tài khoản chỉ tra cứu không được tạo công văn; kiểm tra màn hình quản trị, thông báo, công việc, lưu trữ và bố cục điện thoại/máy tính.
- Công văn đi: tạo, sửa, tệp và bình luận đạt. Trình duyệt và 10 yêu cầu thao tác trực tiếp đều báo đang xây dựng; database không phát sinh bước duyệt, số phát hành hoặc trạng thái công văn đi ngoài bản nháp.
- Tùy chỉnh bộ quyền, khôi phục mật khẩu qua email và xuất Excel báo đang xây dựng; yêu cầu thay đổi bộ quyền không làm đổi quyền hiện tại.
- Các ca nghiệp vụ ghi dữ liệu chạy trên database kiểm thử riêng. Database bàn giao vẫn có 12 tài khoản, 40 công văn đến và 30 bản nháp công văn đi mẫu, không có hồ sơ hoặc danh mục của đợt kiểm thử.

Kết quả trên xác nhận các tình huống đã chạy, không phải chứng nhận hoàn thiện toàn bộ yêu cầu của bản đầy đủ. Con số 60% thể hiện phạm vi phiên bản phát triển đã thống nhất.
