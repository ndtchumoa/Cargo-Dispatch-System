# Biên bản đánh giá mức sẵn sàng nghiệm thu

**v0.9.3 · Hồ sơ chốt ngày 2027-01-03, chờ chủ dự án duyệt phát hành theo ngoại lệ TC-11.** Phạm vi trình duyệt gồm sáu quy tắc phân công bên dưới và 66 ca đã xác định. Chưa phát hành tag hay GitHub Release.

Ngày 2027-01-03, [TC-15.A](evidence/v0_9_3/tc_15/tc_15_clean_clone.md) đạt trên bản dựng từ `39392dd`. [TC-16.A](test_results.md#tc-16a-ở-v093) đã phục hồi và đối soát đạt. Tổng cộng 60/66 ca đã chạy (90,9%), 60/60 đạt (100%), 6 ca TC-11 bị chặn. Tỷ lệ thực thi ca không thay thế độ bao phủ yêu cầu. Đã xác minh đăng nhập, hai luồng phía máy chủ và nội dung bản in. Chưa kiểm tra thao tác trên biểu mẫu. TC-13.B–G dùng quyền đầy đủ.

## Sáu quy tắc đã duyệt

Ngày 2027-01-03, chủ dự án xác nhận cả sáu quy tắc phân công cho v0.9.3. Quyết định này áp dụng cho [các ca đã chạy](test_results.md) ở lớp đối tượng và dịch vụ. Nghiệm thu toàn phiên bản và phát hành được xét riêng.

| Ca | Quy tắc | Bằng chứng |
| --- | --- | --- |
| TC-03.G | Chặn đổi tuyến đơn khi phiếu còn mở. Cho phép đổi sau khi hủy ghi sổ hợp lệ nếu không còn phiếu mở. | [Đổi tuyến](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.H | Chặn sửa cấu trúc chặng của tuyến có phân công đang mở. | [Sửa chặng](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-04.F | Giữ xe cả khi còn đơn chưa nhận. Chỉ trả xe khi mọi đơn trên phiếu đã giao xong chặng hoặc hoàn trả. | [Phiếu nhiều đơn](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.G | Hủy ghi sổ phải giữ nguyên trạng thái `Maintenance` hoặc `Inactive` của xe. | [Hủy ghi sổ](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.H | Từ chối ghi sổ nếu xe đã được đánh dấu xóa, kể cả sau khi chọn trên phiếu nháp. | [Xe](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.I | Từ chối ghi sổ nếu nhân viên đã được đánh dấu xóa, kể cả sau khi chọn trên phiếu nháp. | [Nhân viên](evidence/v0_9_3/tc_04/tc_04_results.txt) |

## Đề nghị phát hành v0.9.3

| Hạng mục | Kết luận trình duyệt |
| --- | --- |
| Mã nguồn | Ứng viên `39392dd605d91555534a8f0a1c6b0c1995606b6c`, Git tree `src/cf` là `ad178445d39d45eedaa7aeb35eb52540047e11ab`. [Biên bản](test_results.md) phân biệt 59 ca trên bản làm việc và TC-15.A trên clone sạch. |
| Bao phủ | Theo [ma trận](traceability_matrix.md), 15/16 yêu cầu có ít nhất một ca đã chạy (93,75%). NFR-02 chỉ có TC-11. Các phần đồng thời của FR-04, FR-06 và FR-09 vẫn chưa được xác minh. |
| Nghiệp vụ | Hai luồng giao và trả đạt. Chưa đủ bằng chứng để xác nhận toàn bộ quy tắc quan trọng khi ghi đồng thời. FR-11 được đối chiếu theo công thức hiện hành. [ADR-002](../docs/decisions/adr_002_invoice_amount_policy.md) vẫn chờ quyết định. |
| Phạm vi sử dụng đề xuất | Chỉ một phiên ghi tại một thời điểm. Chưa có căn cứ xác nhận an toàn khi nhiều người ghi đồng thời. |
| Phục hồi | Giữ bản sao lưu ngoài Git. Nếu phát hiện lệch chứng từ hoặc số dư, dừng ghi, giữ bằng chứng và [phục hồi trên bản riêng](../docs/guides/backup_recovery.md) để đối soát trước khi sử dụng lại. |

Trước khi gắn tag, hoàn tất [quy trình Git](../rules.md#git) qua pull request, kiểm tra bản phát hành từ working tree sạch và so sánh `git rev-parse HEAD:src/cf` với mã tree trên. Nếu cấu hình khác, đánh giá lại bằng chứng bị ảnh hưởng. Ghi riêng người duyệt, ngày và commit phát hành thực tế sau khi có quyết định.

## Ngoại lệ TC-11 cho v0.9.3

Ngày 2027-01-02, chủ dự án chấp nhận phát hành với TC-11 chưa đạt nếu không xử lý được. [TC-11.A–F đang `Blocked`](test_results.md#tc-11-chưa-đạt-ở-v093) do không có môi trường chạy hai phiên, rủi ro ghi đồng thời chưa được loại trừ. Ngoại lệ này không bao gồm các ca khác, chưa phải quyết định nghiệm thu và không thay cho phê duyệt commit, tag hay release.

**Cam kết cho v0.10.0.** Ngày 2027-01-03, chủ dự án giao xử lý TC-11 trong [phiên bản kế tiếp](../docs/project/roadmap.md). Chuẩn bị hai phiên độc lập trên cùng infobase thử, chạy lại đúng sáu ca, sửa sai lệch nếu có và lưu bằng chứng giao dịch chồng lấn cùng kết quả đọc lại. Chỉ đóng NFR-02 khi cả sáu ca đạt. Ngoại lệ v0.9.3 hết hiệu lực ở bản kế tiếp.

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
