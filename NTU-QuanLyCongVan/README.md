# Chạy project

Yêu cầu: .NET SDK 10 và SQL Server localhost.

- Chạy CHAY-DEMO.cmd, rồi mở http://localhost:5092.
- Tài khoản: vanthu, truongcntt, canbocntt, lanhdao, admin, tracuu.
- Mật khẩu: .local/demo-credentials.txt.
- Visual Studio: mở NtuDocumentManagement.sln, chọn NtuDocumentManagement.Web làm Startup Project, nhấn F5. Dừng cửa sổ CHAY-DEMO trước khi F5 để tránh trùng cổng.

Database: NtuDocumentManagement_FDemo_fd4ecfcf. Giữ file tài khoản, App_Data và tệp đính kèm để dùng dữ liệu hiện tại. bin/obj là kết quả build, tự sinh lại khi chạy.

Cập nhật 17/11/2026: project dùng Server=.\SQLEXPRESS, database NtuDocumentManagement_FDemo_fd4ecfcf. SQL chuyển máy: database/NtuDocumentManagement-SQLEXPRESS.sql (đã chạy được trên SQL Server Express 2022). File .bak cũ thuộc SQL Server 2025, không restore vào Express 2022.
