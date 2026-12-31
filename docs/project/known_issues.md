# Hạn chế và vấn đề cần xác minh

[GitHub Issues](https://github.com/ndtchumoa/Cargo-Transportation-Management/issues) là nơi theo dõi lỗi chính thức. Các quan sát dưới đây dựa trên [lượt kiểm thử](../../qa/test_results.md) và đánh giá mã nguồn.

| Chủ đề | Ảnh hưởng | Cách xác minh hoặc đóng |
| --- | --- | --- |
| Khoản phải thu | Chưa có cơ sở chốt tổng tiền kỳ vọng cho FR-11 | Duyệt [ADR-002](../decisions/adr_002_invoice_amount_policy.md), đối chiếu TC-09 |
| Quyền tài xế | TC-10 đã đạt ở lớp dịch vụ, chưa kiểm tra đủ biểu mẫu | Xác minh danh sách và lệnh trên giao diện theo từng vai trò |
| Hoàn trả | TC-07 đạt với dữ liệu mới. Ngày trả cũ có thể thiếu giờ | Sao lưu và kiểm tra dữ liệu lịch sử trước khi cập nhật. TC-15 đã đạt trên clone sạch |
| Phân công | TC-03.F và TC-04.E đã đạt trên bản sửa. Vẫn còn rủi ro tài nguyên đánh dấu xóa và ghi đồng thời | [Rà soát và kiểm tra lại](../technical/assignment_review.md) |
| Cạnh tranh khi ghi | Kiểm tra tuần tự chưa chứng minh an toàn khi hai phiên tranh cùng tài nguyên | Chạy TC-11, bổ sung ca ghi lặp vận đơn theo [ADR-001](../decisions/adr_001_shipment_tracking_model.md) |
| Dữ liệu mô phỏng | [DemoData](../../src/cf/CommonModules/DemoData/Ext/Module.bsl) dừng khi kỳ đã có đơn. Sau một lô thành công một phần, chạy lại có thể không tạo các đơn thiếu | Giữ kết quả lô, tái lập trên infobase thử mới với cùng dữ liệu nền |
| Hiệu năng | Đã đo 60 mẫu, chưa có ngưỡng thời gian được duyệt | Đối chiếu TC-12 trên môi trường ổn định |
| Phục hồi | Nạp cấu hình trống chưa chứng minh phục hồi dữ liệu | [Diễn tập trên bản riêng](../guides/backup_recovery.md), đối chiếu chứng từ và số dư |

Khi tái hiện được sai lệch, ghi điều kiện, bước thực hiện, kết quả mong đợi và thực tế trong [biên bản](../../qa/test_results.md). Soạn issue tiếng Anh, xin xác nhận trước khi tạo rồi liên kết issue tại đây.
