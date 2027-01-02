# Biên bản đánh giá mức sẵn sàng nghiệm thu

**v0.9.3 đang chờ kiểm thử và nghiệm thu.** Bản v0.9.2 (`3eada76`) đã phát hành theo ngoại lệ. TC-11 còn thiếu bằng chứng hai phiên. Không kế thừa ngoại lệ hoặc kết quả đạt từ các bản trước.

[Kiểm tra cấu hình ngày 2027-01-02](test_results.md#kiểm-tra-cấu-hình-v093) đạt trên bản làm việc. Chưa chọn commit ứng viên. Lượt 2027-01-03 trên bản làm việc: 59/66 ca đạt, 6 ca TC-11 bị chặn, TC-15.A chưa chạy. Độ bao phủ thực thi 89,4%, tỷ lệ đạt trên ca đã thực thi 100%. Kết quả ở lớp dịch vụ và đối tượng, chưa kiểm tra giao diện. Kỳ vọng TC-03.G–H và TC-04.F–I còn chờ chủ nghiệp vụ xác nhận. [TC-16.A](test_results.md#tc-16a-ở-v093) đã phục hồi và đối soát đạt.

## Điều kiện xét v0.9.3

- Đối chiếu [66 biến thể](test_results.md) với commit ứng viên. Cần bằng chứng TC-03.G–H, TC-04.F–I, TC-11.A–F và toàn bộ hồi quy. Chưa có kết luận về an toàn đồng thời nếu chỉ chạy tuần tự.
- Chốt cách xử lý xe còn đơn chưa nhận và sửa tuyến sau phân công. Ghi riêng ảnh hưởng của ADR-002 đến FR-11. Không dùng số tiền hiện hành làm quyết định chính sách.
- Kiểm tra TC-15.A và TC-16.A, rà soát lỗi, bằng chứng Critical và High. Báo riêng tỷ lệ đạt và độ bao phủ. Phải thực thi 100% quy tắc quan trọng, 100% luồng chính và ít nhất 90% yêu cầu trong phạm vi, tương đương tối thiểu 15 nếu giữ đủ 16 yêu cầu.
- Chưa ký nghiệm thu khi còn ca bắt buộc bị chặn, sai lệch nghiêm trọng hoặc thiếu bằng chứng. Xét [điều kiện phát hành](../rules.md#release) riêng ở từng mốc.

## Ngoại lệ TC-11 cho v0.9.3

Ngày 2027-01-02, chủ dự án chấp nhận phát hành với TC-11 chưa đạt nếu không xử lý được. [TC-11.A–F đang `Blocked`](test_results.md#tc-11-chưa-đạt-ở-v093) do không có môi trường chạy hai phiên, rủi ro ghi đồng thời chưa được loại trừ. Ngoại lệ này không bao gồm các ca khác, chưa phải quyết định nghiệm thu và không thay cho phê duyệt commit, tag hay release.

## Hồ sơ các lần thử trước

Cấu hình xuất đầu tại `5b9176b`, bản kiểm tra lại tại `60c277a`. Nền tảng kiểm tra lần đầu là 1C:Enterprise Training 8.3.25.1560 trên Windows.

### Bằng chứng ban đầu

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
2. Người kiểm thử ghi commit thực chạy, phiên bản, dữ liệu, tài khoản theo vai trò và bằng chứng đã che thông tin. Chạy hồi quy trong phạm vi 66 ca và đối chiếu với [điều kiện chất lượng](../rules.md#qa).
3. Người quản lý bản thử ghi nhận lần phục hồi, chạy hai luồng thử nhanh và xác minh khả năng quay lui.
4. Đối chiếu [các điểm còn mở](../docs/project/known_issues.md) và [điều kiện phát hành](../rules.md#release). Nếu thiếu bằng chứng, giữ trạng thái chờ.
5. Khi chủ dự án quyết định, ghi ngày, người duyệt, commit, phạm vi được chấp thuận, ngoại lệ, rủi ro và liên kết bằng chứng. Quyết định phát hành cần phê duyệt riêng.
