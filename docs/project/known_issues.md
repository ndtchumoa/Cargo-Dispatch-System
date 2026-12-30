# Hạn chế và vấn đề cần xác minh

[GitHub Issues](https://github.com/ndtchumoa/Cargo-Dispatch-System/issues) là nơi theo dõi lỗi chính thức. Tại thời điểm rà soát, truy vấn không trả về issue mở. Các mục dưới đây là câu hỏi nghiệp vụ và giới hạn bằng chứng, chưa được phân loại thành lỗi chương trình.

| Chủ đề | Ảnh hưởng | Cách xác minh hoặc đóng |
| --- | --- | --- |
| Khoản phải thu | Chưa có cơ sở chốt tổng tiền kỳ vọng cho FR-11 | Duyệt [ADR-002](../decisions/adr_002_invoice_amount_policy.md), đối chiếu TC-09 |
| Quyền tài xế | XML và mã xử lý chưa chứng minh hiệu lực với người dùng thật | Chạy TC-10 bằng hai tài khoản riêng và thử thêm tài khoản chưa gắn nhân viên |
| Cạnh tranh khi ghi | Kiểm tra tuần tự chưa chứng minh an toàn khi hai phiên tranh cùng tài nguyên | Chạy TC-11, bổ sung ca ghi lặp vận đơn theo [ADR-001](../decisions/adr_001_shipment_tracking_model.md) |
| Dữ liệu mô phỏng | [DemoData](../../src/cf/CommonModules/DemoData/Ext/Module.bsl) dừng khi kỳ đã có đơn. Sau một lô thành công một phần, chạy lại có thể không tạo các đơn thiếu | Giữ kết quả lô, tái lập trên infobase thử mới với cùng dữ liệu nền |
| Hiệu năng | Chưa có số đo hoặc ngưỡng thời gian được duyệt | Chạy TC-12 theo cỡ lô khả thi và ghi giới hạn môi trường |
| Phục hồi | Nạp cấu hình trống chưa chứng minh phục hồi dữ liệu | [Diễn tập trên bản riêng](../guides/backup_recovery.md), đối chiếu chứng từ và số dư |

Khi tái hiện được sai lệch, ghi điều kiện, bước thực hiện, kết quả mong đợi và thực tế trong [biên bản](../../qa/test_results.md). Soạn issue tiếng Anh, xin xác nhận trước khi tạo rồi liên kết issue tại đây.
