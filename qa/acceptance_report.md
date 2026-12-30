# Biên bản đánh giá mức sẵn sàng nghiệm thu

**Kết luận hiện tại — chưa đủ bằng chứng để nghiệm thu.** Đây là bản tổng hợp hồ sơ, chưa có xác nhận bàn giao hoặc phát hành. Mốc dự kiến là `0.9.0`. Cấu hình xuất đầu tại `5b9176b`, bản kiểm tra lại tại `60c277a`. Nền tảng kiểm tra lần đầu là 1C:Enterprise Training 8.3.25.1560 trên Windows.

## Bằng chứng hiện có

| Hạng mục | Ghi nhận | Căn cứ |
| --- | --- | --- |
| Xuất và dựng cấu hình | Đã kiểm tra trong lần xuất đầu | [Biên bản kỹ thuật](test_results.md) ghi nhận nạp và cập nhật vào infobase trống |
| Kiểm tra cấu hình | Không báo lỗi trong ba ngữ cảnh đã chọn ở lần kiểm tra trước | Server, ThinClient, ExternalConnection |
| Nghiệp vụ và tái lập | Lượt đầu 11 Passed, 3 Failed, 1 Blocked. TC-07, TC-10 và TC-15 đạt khi thử lại tại `60c277a` | [Kế hoạch](test_plan.md) và [kết quả](test_results.md) |
| Bao phủ yêu cầu | Chưa chốt phạm vi phát hành, chưa có tỷ lệ thực thi được nghiệm thu | [Ma trận truy vết](traceability_matrix.md) |
| Tài chính | Chờ chủ nghiệp vụ xác nhận | [ADR-002](../docs/decisions/adr_002_invoice_amount_policy.md) |
| Phục hồi dữ liệu và thử nhanh | Chưa có bằng chứng hoàn thành | [Phục hồi](../docs/guides/backup_recovery.md) và [thử nhanh](README.md) |

Lượt 31/12/2026 trên nền `b16869d` đạt 11/14 nhóm có kết luận (78,57%). Bản vá đã qua hai luồng nghiệp vụ và [đối soát báo cáo](demo_experiments.md). Đã dựng lại từ Git. TC-11 vẫn chờ môi trường hỗ trợ hai phiên. Không dùng dữ liệu mẫu dự kiến hoặc số sự kiện lịch sử để thay kết quả thực hiện.

## Trình tự xét lại

1. Chủ nghiệp vụ duyệt phạm vi, danh sách quy tắc quan trọng và kỳ vọng tài chính.
2. Người kiểm thử ghi commit thực chạy, phiên bản, dữ liệu, tài khoản theo vai trò và bằng chứng đã che thông tin. Bổ sung ca thiếu, chạy hồi quy và đối chiếu với [điều kiện chất lượng](../rules.md#qa).
3. Người quản lý bản thử ghi nhận lần phục hồi, chạy hai luồng thử nhanh và xác minh khả năng quay lui.
4. Đối chiếu [các điểm còn mở](../docs/project/known_issues.md) và [điều kiện phát hành](../rules.md#release). Nếu thiếu bằng chứng, giữ trạng thái chờ.
5. Khi chủ dự án quyết định, ghi ngày, người duyệt, commit, phạm vi được chấp thuận, ngoại lệ, rủi ro và liên kết bằng chứng. Quyết định phát hành cần phê duyệt riêng.
