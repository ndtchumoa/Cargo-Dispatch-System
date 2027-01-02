# Lộ trình phát triển

## Ba ưu tiên đến v1.0.0

Dùng v0.9.2 (`3eada76`) làm mốc so sánh. Các tuần tính từ lúc chốt phạm vi, có thể lùi nếu thiếu môi trường hoặc quyết định nghiệp vụ. Các phiên bản dưới đây là đề xuất.

| Thời điểm | Mục tiêu và thứ tự xử lý | Điều kiện chuyển bước |
| --- | --- | --- |
| Tuần 1–3 · v0.9.3 | Bảo toàn phân công. Chuẩn bị hai phiên ngay tuần đầu, chốt thời điểm trả xe và quy tắc sửa tuyến. Kiểm tra đổi tải, sửa chặng, hủy phiếu và tranh chấp | Đối chiếu đủ [66 ca](../../qa/test_results.md), gồm TC-15.A và TC-16.A. Nếu vẫn thiếu môi trường hai phiên, ghi riêng [ngoại lệ TC-11.A–F](../../qa/acceptance_report.md#ngoại-lệ-tc-11-cho-v093) khi xét phát hành. Không còn sai lệch phiếu, xe hoặc số dư |
| Tuần 4–5 · v0.10.0 | Chủ nghiệp vụ chốt [ADR-002](../decisions/adr_002_invoice_amount_policy.md), phân biệt cước, giá trị khai báo và tiền thu hộ. Duyệt [quyền hiệu lực](../technical/permissions.md) | TC-08.D, TC-09.D, TC-10.C–D đạt. Cập nhật kỳ vọng TC-09.A theo quyết định, đối chiếu hóa đơn, bản in và báo cáo theo tuyến |
| Tuần 6 · v0.10.1 | Đo lại cùng dữ liệu, ưu tiên giảm truy vấn lặp khi ghi sổ và thời gian chờ khóa | TC-12.B–C đạt ngưỡng đã duyệt, không làm sai kết quả TC-03, TC-04 và TC-11 |
| Tuần 7–8 · v1.0.0-rc.1 | Chạy đủ 74 ca trên ứng viên, diễn tập nâng cấp và quay lui TC-16.B–C | Có bằng chứng theo phiên bản, đối soát dữ liệu và [biên bản nghiệm thu](../../qa/acceptance_report.md) |
| Sau nghiệm thu · v1.0.0 | Chốt hồ sơ bàn giao và phiên bản chính thức | Chủ dự án duyệt phát hành đúng commit đã kiểm tra |

Áp dụng [điều kiện phát hành](../../rules.md#release) ở từng mốc. Phải chạy đủ quy tắc quan trọng và luồng chính, bao phủ ít nhất 90% yêu cầu trong phạm vi, đạt mọi kiểm thử liên quan và không còn lỗi nghiêm trọng. Kiểm tra clone sạch, nạp mới, cập nhật cơ sở dữ liệu, CheckConfig, dữ liệu mẫu, hai luồng thử nhanh và phục hồi. Rà soát README, tài liệu, changelog và trạng thái Git trước khi xin duyệt. Ngoại lệ cũ không chuyển sang bản mới.

## Các mốc kiểm tra ban đầu

| Mốc | Công việc | Điều kiện kết thúc | Trạng thái |
| --- | --- | --- | --- |
| M0 · Lưu cấu hình | Xuất nguyên trạng, nạp vào infobase mới, chạy CheckConfig | [Kết quả kỹ thuật](../../qa/test_results.md) và đủ tệp cấu hình | Đã kiểm tra |
| M1 · Quy trình chuẩn | Chạy TC-13 và TC-14, sau đó TC-01 đến TC-06. Đối chiếu cước, xe, vận đơn và số dư | Có bằng chứng từng bước A → B → C, kể cả thời gian chờ ở B | Đã thử BSL, còn xác minh giao diện |
| M2 · Ngoại lệ và tài chính | Chạy TC-07 đến TC-09. Xác nhận cách tính khoản phải thu | Ví dụ tính tiền được duyệt, khớp chứng từ, bản in và báo cáo | TC-07 đạt, chờ duyệt khoản thu |
| M3 · Quyền và tải | Chạy TC-10 đến TC-12 với hai phiên và các lô tăng dần | Lưu ma trận quyền, kết quả tranh chấp và số đo hiệu năng | TC-10 đạt, đã đo tải, còn chặn hai phiên |
| M4 · Bàn giao | Chạy TC-15 từ một bản clone sạch, tổng hợp lỗi và hướng dẫn | Nạp cấu hình, cập nhật database, chạy CheckConfig, dựng dữ liệu mẫu và hoàn thành [hai luồng thử nhanh](../../qa/README.md) | TC-15 đạt ở `60c277a`, chưa nghiệm thu |

## Hướng phát triển sau nghiệm thu

- v1.1 đề xuất bảng theo dõi đơn chờ khi đã chốt cách tính thời gian tại điểm trung chuyển.
- v1.2 đề xuất quản lý bảo trì và khả dụng của đội xe sau khi thống nhất lịch vận hành.
- v1.3 cân nhắc quét mã bàn giao và GPS sau khi đánh giá thiết bị, quyền truy cập và thời hạn lưu dữ liệu.
- v2.0 chỉ thử gợi ý điều phối khi có lịch sử đủ tin cậy để so sánh quãng đường, tải và thời gian giao với điều phối thủ công.
