# Biên bản kiểm thử

## Kết quả v0.9.3

Ứng viên `39392dd` có 60 `Passed`, 6 `Blocked` (TC-11.A–F), 0 `Not Run`. Đã chạy 60/66 ca (90,9%), đạt 60/60 ca đã chạy. Tám ca thuộc [các mốc sau](traceability_matrix.md) nằm ngoài mẫu số.

**Cách chạy ngày 2027-01-03 (UTC+7).** Windows, 1C:Enterprise Training 8.3.25.1560, chế độ tệp. Riêng [TC-15.A](evidence/v0_9_3/tc_15/tc_15_clean_clone.md) chạy từ clone sạch tại `39392dd`. Nguồn của 59 ca trước là `ac772bd` cộng working tree chưa commit, xem [blob các module](#kiểm-tra-cấu-hình-v093). Bản sao `src/cf` được gắn mã thử tạm ngoài Git, gọi đối tượng và dịch vụ phía máy chủ trên infobase thử với dữ liệu giả ngày D = 12/10/2026 theo [kịch bản](test_cases.md).

Giới hạn của kết quả:

- Chưa thao tác qua giao diện, kể cả nhập liệu của TC-13.
- TC-13.B–G chạy bằng quyền đầy đủ, không phải `OrderIntakeClerk` như [kế hoạch](test_plan.md#tc-13).
- Chủ dự án đã [duyệt sáu quy tắc](acceptance_report.md#sáu-quy-tắc-đã-duyệt) của TC-03.G–H và TC-04.F–I ngày 2027-01-03.

| Mã | Vai trò | Trạng thái | Thực tế | Bằng chứng |
| --- | --- | --- | --- | --- |
| TC-01.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 99 / 99,99 / 100 / 199,99 / 200 kg cho 9.900 / 9.999 / 15.000 / 29.999 / 40.000 | [log](evidence/v0_9_3/tc_01/tc_01_results.txt) |
| TC-01.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 99,99 km cho 49.995, 100 km báo thiếu giá | [log](evidence/v0_9_3/tc_01/tc_01_results.txt) |
| TC-01.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 1.999,99 kg cho 399.998, 2.000 kg thiếu giá | [log](evidence/v0_9_3/tc_01/tc_01_results.txt) |
| TC-01.D | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Bậc chồng lấn bị từ chối, cước giữ 25.000 | [log](evidence/v0_9_3/tc_01/tc_01_results.txt) |
| TC-02.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | D−1 23:59:59 cho 15.000, D 00:00 cho 25.000 | [log](evidence/v0_9_3/tc_02/tc_02_results.txt) |
| TC-02.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Ngày trước kỳ giá đầu, đơn không lưu được | [log](evidence/v0_9_3/tc_02/tc_02_results.txt) |
| TC-03.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 999,99 kg ghi sổ được | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 1.000 kg ghi sổ được | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 1.000,01 và 1.001 kg bị chặn | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.D | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Đơn trùng dòng bị chặn | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.E | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Bốn trường thiếu đều bị chặn | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.F | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Chặn sửa tải khi phiếu mở, sau hủy ghi lại 1.050 kg bị chặn | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.G | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Chặn đổi tuyến khi phiếu mở, sau hủy đổi được, cước 25.000 | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-03.H | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Chặn đổi điểm và độ dài chặng khi phiếu mở, tuyến không dùng vẫn sửa được | [log](evidence/v0_9_3/tc_03/tc_03_results.txt) |
| TC-04.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Khác ca và ngày kế tiếp ghi được | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Trùng nhân viên cùng ca bị chặn | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Xe đang đi bị chặn | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.D | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Danh mục Maintenance, Inactive bị chặn | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.E | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Sổ Inactive, Maintenance, trống bị chặn, đối chứng ghi được | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.F | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Xe còn giữ sau đơn đầu, chặn trả tay và phân lại, Active sau đơn cuối | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.G | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Hủy giữ Maintenance hoặc Inactive, đối chứng thường về Active. Trạng thái tiền đề đặt bằng mã máy chủ | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.H | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Xe đánh dấu xóa bị chặn, bỏ dấu ghi được | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-04.I | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Nhân viên đánh dấu xóa bị chặn, thay người ghi được | [log](evidence/v0_9_3/tc_04/tc_04_results.txt) |
| TC-05.A | SystemAdministrator + Dispatcher | Passed | Nhận hàng, đơn đang đi, số dư 1 | [log](evidence/v0_9_3/tc_05/tc_05_results.txt) |
| TC-05.B | SystemAdministrator + Dispatcher | Passed | Một vận đơn chờ tại B, X rảnh | [log](evidence/v0_9_3/tc_05/tc_05_results.txt) |
| TC-05.C | SystemAdministrator + Dispatcher | Passed | Phiếu nháp và đơn ngoài phiếu bị chặn | [log](evidence/v0_9_3/tc_05/tc_05_results.txt) |
| TC-05.D | SystemAdministrator + Dispatcher | Passed | Không hủy được phiếu đã có vận đơn | [log](evidence/v0_9_3/tc_05/tc_05_results.txt) |
| TC-05.E | SystemAdministrator + Dispatcher | Passed | Ghi lại không sinh vận đơn mới | [log](evidence/v0_9_3/tc_05/tc_05_results.txt) |
| TC-06.A | SystemAdministrator + Dispatcher | Passed | Delivered, số dư 0, Y rảnh | [log](evidence/v0_9_3/tc_06/tc_06_results.txt) |
| TC-06.B | SystemAdministrator + Dispatcher | Passed | Xe chỉ rảnh sau đơn cuối | [log](evidence/v0_9_3/tc_06/tc_06_results.txt) |
| TC-06.C | SystemAdministrator + Dispatcher | Passed | Chặn khi chặng trước chưa giao | [log](evidence/v0_9_3/tc_06/tc_06_results.txt) |
| TC-06.D | SystemAdministrator + Dispatcher | Passed | Giờ giao sớm hơn 1 giây bị chặn, cùng giờ được nhận | [log](evidence/v0_9_3/tc_06/tc_06_results.txt) |
| TC-07.A | SystemAdministrator + Dispatcher | Passed | Returned, một sự kiện hoàn trả, số dư 0 | [log](evidence/v0_9_3/tc_07/tc_07_results.txt) |
| TC-07.B | SystemAdministrator + Dispatcher | Passed | Tắt hoàn trả hoặc thiếu lý do đều bị chặn | [log](evidence/v0_9_3/tc_07/tc_07_results.txt) |
| TC-08.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Hóa đơn gồm hai đơn | [log](evidence/v0_9_3/tc_08/tc_08_results.txt) |
| TC-08.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Đơn chưa giao hoặc đã có hóa đơn bị chặn | [log](evidence/v0_9_3/tc_08/tc_08_results.txt) |
| TC-08.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Khác người gửi và đơn trùng bị chặn | [log](evidence/v0_9_3/tc_08/tc_08_results.txt) |
| TC-09.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Tổng 2.025.000 khớp bản in, báo cáo ghi cước 25.000. Chính sách FR-11 vẫn chờ ADR-002 | [log](evidence/v0_9_3/tc_09/tc_09_results.txt) |
| TC-09.B | SystemAdministrator + Dispatcher | Passed | Hai lượt giao, một đơn có hóa đơn, cước 25.000 | [log](evidence/v0_9_3/tc_09/tc_09_results.txt) |
| TC-09.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Hóa đơn đã trả tiền không sửa hoặc đánh dấu xóa được | [log](evidence/v0_9_3/tc_09/tc_09_results.txt) |
| TC-10.A | Driver (thin client) | Passed | A1 nhận đúng một lần, A2 không thấy và bị từ chối | [log](evidence/v0_9_3/tc_10/tc_10_results.txt) |
| TC-10.B | Driver (thin client) | Passed | Tài khoản chưa gắn nhân viên bị từ chối | [log](evidence/v0_9_3/tc_10/tc_10_results.txt) |
| TC-11.A | — | Blocked | Training không cho hai phiên, chưa chạy | [lý do](#tc-11-chưa-đạt-ở-v093) |
| TC-11.B | — | Blocked | Training không cho hai phiên, chưa chạy | [lý do](#tc-11-chưa-đạt-ở-v093) |
| TC-11.C | — | Blocked | Training không cho hai phiên, chưa chạy | [lý do](#tc-11-chưa-đạt-ở-v093) |
| TC-11.D | — | Blocked | Training không cho hai phiên, chưa chạy | [lý do](#tc-11-chưa-đạt-ở-v093) |
| TC-11.E | — | Blocked | Training không cho hai phiên, chưa chạy | [lý do](#tc-11-chưa-đạt-ở-v093) |
| TC-11.F | — | Blocked | Training không cho hai phiên, chưa chạy | [lý do](#tc-11-chưa-đạt-ở-v093) |
| TC-12.A | SystemAdministrator + Dispatcher | Passed | 60 mẫu hợp lệ, xem bảng dưới. Không đánh giá ngưỡng tốc độ | [log](evidence/v0_9_3/tc_12/tc_12_timings.txt) |
| TC-13.A | OrderIntakeClerk (thin client) và quản trị | Passed | Đơn chờ, cước 25.000 | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-13.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Trùng người gửi và nhận bị chặn | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-13.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Thiếu từng bên bị chặn | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-13.D | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | 0 kg bị chặn | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-13.E | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | −0,01 thành 0 ở lớp đối tượng rồi bị chặn | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-13.F | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | −1 thành 0 ở lớp đối tượng, không lưu giá trị âm. Đơn khai báo 0 lưu được | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-13.G | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Khách đã đánh dấu xóa bị chặn | [log](evidence/v0_9_3/tc_13/tc_13_results.txt) |
| TC-14.A | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Tuyến 50 km cho cước 25.000 | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.B | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Tuyến Suspended bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.C | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Tuyến không có chặng bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.D | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Chặng không nối tiếp bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.E | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Số thứ tự trùng bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.F | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Thứ tự không bắt đầu từ 1 hoặc bị khuyết bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.G | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Độ dài 0 và −1 bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-14.H | Quản trị đầy đủ (infobase chưa có người dùng) | Passed | Điểm đầu trùng điểm cuối bị chặn | [log](evidence/v0_9_3/tc_14/tc_14_results.txt) |
| TC-15.A | SystemAdministrator + Dispatcher, kiểm tra đăng nhập theo vai trò | Passed | Clone sạch trước và sau. CheckConfig đạt, 2 lượt giao, 1 lượt trả, 1 hóa đơn Paid 25.000 VND khớp bản in và báo cáo | [Log](evidence/v0_9_3/tc_15/tc_15_clean_clone.md) |
| TC-16.A | SystemAdministrator + Dispatcher | Passed | Bản phục hồi khớp nguồn, hai luồng thử nhanh đạt, nguồn không đổi | [log](evidence/v0_9_3/tc_16/tc_16_restore.txt) |

### TC-12.A ở v0.9.3

| Số đơn 1 kg | Số mẫu | Trung vị (ms) | p95 (ms) | Lời gọi Query.Execute trong DispatchRules |
| --- | --- | --- | --- | --- |
| 10 | 20 | 54,5 | 78 | 31 |
| 100 | 20 | 413,5 | 566 | 301 |
| 500 | 20 | 10.872,5 | 12.460 | 1.501 |

p95 là mẫu thứ 19 sau sắp xếp. Ở cỡ 500, năm lượt đầu mất 5,4–6,2 giây, phần lớn lượt sau mất 8–14 giây, chưa xác định nguyên nhân. Không so trực tiếp với số đo ở lượt trước vì điều kiện máy không được kiểm soát.

### TC-16.A ở v0.9.3

Sao lưu `.dt` 359.229 byte, SHA-256 `9DA039B5813B22576B48EF50AB87E041299E5792AB3B5C9FE014E756CA797B7D`, không đưa lên Git. Phục hồi vào infobase trống. Bảng đối soát gồm đơn đủ bốn trạng thái, phiếu, vận đơn với giờ nhận, giao, trả, hóa đơn đã trả tiền, số dư theo điểm và trạng thái xe. Tổng tiền hóa đơn đối chiếu qua cước, giá trị khai báo và liên kết đơn, không đọc thành một số riêng. Chưa ghi thời gian phục hồi.

### Kiểm tra cấu hình v0.9.3

Ngày 2027-01-02 trên Windows, 1C:Enterprise Training 8.3.25.1560, chế độ tệp. Dùng Designer trên infobase tạm mới, không nạp dữ liệu nghiệp vụ. Nguồn là working tree tại `ac772bd` với bốn module BSL dưới đây. Đối chiếu bằng `git hash-object <đường_dẫn>` từ gốc kho.

| Module trong `src/cf` | Git blob |
| --- | --- |
| `Catalogs/RouteSegment/Ext/ObjectModule.bsl` | `ece4d719fc800b513855119736b60c9d3598b2ec` |
| `CommonModules/DispatchRules/Ext/Module.bsl` | `f3164f77088ab4a2c4064452f5d17bf0e110f0f3` |
| `Documents/Assignment/Ext/ObjectModule.bsl` | `2a7ca583f07ff05a5a9c5699ee5592e7c9983bc6` |
| `Documents/Order/Ext/ObjectModule.bsl` | `536abfc8544096c322b6435e14a333d3f7ee6076` |

| Thao tác Designer | Mã thoát | Trích log |
| --- | --- | --- |
| `/LoadConfigFromFiles <PROJECT_ROOT>/src/cf /UpdateDBCfg` | 0 | `Configuration successfully updated` |
| `/CheckConfig -Server -ThinClient -ExternalConnection` | 0 | `No errors found` |

Ngày 2027-01-03 chạy lại trên infobase mới với cùng bốn blob: nạp, cập nhật và CheckConfig đều mã 0, `No errors found`. CheckConfig chỉ xác nhận cấu hình, kết quả nghiệp vụ nằm ở bảng trên. Không tính lần nạp từ working tree là TC-15.A trên clone sạch.

### TC-11 chưa đạt ở v0.9.3

**Ghi nhận 2027-01-02.** TC-11.A–F cần hai phiên trên cùng infobase. Máy kiểm thử chỉ có 1C:Enterprise Training 8.3.25.1560, nền tảng đã từ chối phiên thứ hai ở [lần thử TC-11.B](evidence/v0_9_2/tc_11/tc_11_sessions.txt). Không chạy lại trong lần ghi nhận này. Số cặp đã chạy: 0. Số cặp chồng lấn: 0.

- Chủ dự án chấp nhận phát hành khi TC-11 chưa đạt nếu không xử lý được. Ngoại lệ chỉ áp dụng cho TC-11 ở v0.9.3.
- Rủi ro: chưa chứng minh được hệ thống ngăn hai phiên cùng giữ một xe hoặc ca, lập hai hóa đơn cho một đơn, nhận trùng một đơn hay mất cập nhật tải.
- Để đóng: chạy TC-11.A–F trên môi trường cho phép hai phiên.

Các mục dưới đây giữ kết quả của những lần thử trước.

## Kiểm tra trùng ca sau v0.9.1

**31/12/2026 (UTC+7) · TC-11 vẫn Blocked.** Windows, 1C:Enterprise Training 8.3.25.1560, chế độ tệp. Bản thử từ `75ffd90` trên nhánh `fix/staff-shift-lock`. Thư mục `v0_9_2` là mốc thử dự kiến. Ba infobase mới dùng cùng mã Assignment, gồm một bản nguyên cấu hình và hai bản có thủ tục thử tạm.

| Ca | Kết quả | Quan sát |
| --- | --- | --- |
| TC-11.B | Blocked | Dispatcher chờ trước khi ghi. Training từ chối kết nối của phiên quản trị kiêm điều phối. Hết 20 giây, phiên đầu thoát trước lệnh ghi. |
| TC-11.A và TC-11.C | Blocked | Chưa khởi chạy tranh xe và hóa đơn do thiếu cùng điều kiện hai phiên. |
| Đối chứng tuần tự | Passed | Dispatcher không có quyền quản trị ghi A1 lúc 09:00. Lúc 10:00 cùng ca sáng ngày 12/10/2026, đơn khác và xe khác bị từ chối. Còn một phiếu ghi sổ, xe thứ hai vẫn Active. Sau hủy ghi sổ, ca trống và phiếu thứ hai ghi được. |
| TC-03.A–F và TC-04.A–E | Passed | 11/11 biến thể hồi quy tuần tự đạt, gồm khác ca và khác ngày. CheckConfig không báo lỗi trên bản không gắn mã thử. |

[Nhật ký hai phiên và đối chứng](evidence/v0_9_2/tc_11/tc_11_sessions.txt) · [Kiểm tra cấu hình và hồi quy](evidence/v0_9_2/tc_11/assignment_regression.txt). Chưa xác minh được tác dụng của khóa khi có tranh chấp. Chạy lại [TC-11.A–C](test_cases.md) trên cùng infobase hỗ trợ hai phiên, đối chiếu dữ liệu sau khi cả hai giao dịch kết thúc.

## Kiểm thử lại phân công sau v0.9.0

**31/12/2026 (UTC+7) · TC-03.F và TC-04.E đạt.** Đã chạy 11 biến thể TC-03.A–F và TC-04.A–E trên Windows, 1C:Enterprise Training 8.3.25.1560. Mốc đối chứng là `9693a6f`, bản sửa ở nhánh `fix/assignment-validation`. Nhật ký ghi SHA-256 của hai mô-đun sửa. Thư mục `v0_9_1` dùng cho bản vá dự kiến, chưa phát hành.

Mỗi lượt dùng infobase tệp riêng. Dữ liệu ngày 12/10/2026 theo [kịch bản](test_cases.md). Chạy cùng thủ tục BSL qua mô-đun tạm trên bản sao, với tài khoản quản trị kiêm điều phối. Chạy thêm các phiên thin client tuần tự chỉ có quyền Dispatcher hoặc OrderIntakeClerk. Đọc lại đối tượng sau lệnh ghi để đối chiếu.

| Biến thể | Trước sửa | Sau sửa | Bằng chứng |
| --- | --- | --- | --- |
| TC-03.F | Phiếu đang mở cho xe 1.000 kg vẫn nhận sửa 350 thành 450 kg, tổng 1.050 kg. | Từ chối cả tăng lên 450 và giảm xuống 300. Đơn giữ 350 kg, cước 70.000 VND, tổng phiếu 950 kg. Sửa ghi chú vẫn được. | [Tải sau phân công](evidence/v0_9_1/tc_03/tc_03_retest.txt) |
| TC-03.F sau hủy | Đơn được sửa sau hủy. | Xe về Active. Sửa thành 450 kg được, cước 90.000 VND. Ghi sổ lại bị chặn vì tổng 1.050 kg. | [Hủy và ghi lại](evidence/v0_9_1/tc_03/tc_03_retest.txt) |
| TC-04.E | Xe Active trong danh mục nhưng sổ Inactive hoặc Maintenance đều bị chuyển sang InTransit. | Từ chối, giữ nguyên hai nguồn, phiếu vẫn mới và ca chưa bị chiếm. Bản ghi trống bị chặn. Xe chưa có bản ghi hoặc sổ Active vẫn ghi sổ được. | [Trạng thái xe](evidence/v0_9_1/tc_04/tc_04_retest.txt) |

- TC-03.A–E đạt. 999,99 và 1.000 kg được nhận, 1.000,01 và 1.001 kg bị chặn. Dòng trùng và các trường bắt buộc bị bỏ trống đều có thông báo.
- TC-04.A–D đạt. Khác ca hoặc khác ngày được nhận. Trùng nhân viên cùng ca, xe đang đi hoặc danh mục không hoạt động đều bị chặn.
- [Kiểm tra cấu hình và lô 64 đơn](evidence/v0_9_1/assignment_regression.txt) đạt. Designer nạp bản sửa không kèm mã thử và kiểm tra Server, ThinClient, ExternalConnection. Lô thử riêng tạo đủ 64 đơn, không có lỗi. Đối chiếu 518 dòng đã sắp xếp của đơn, vận đơn, xe và ba tập dữ liệu báo cáo với lô v0.9.0 tại cùng mốc chốt, không có sai lệch. Giờ chờ hiển thị theo thời điểm chạy có thể thay đổi.
- Chưa thử lại TC-11. Giới hạn phiên của Training chưa cho phép kết luận về ghi đồng thời. Không suy ra kết quả của toàn bộ 56 biến thể từ lượt này.

## Kiểm tra kỹ thuật lần xuất đầu

Môi trường Windows, 1C:Enterprise Training 8.3.25.1560. Designer đọc bản sao riêng của infobase. Cấu hình được nạp vào một infobase trống khác.

| Bước | Kết quả | Bằng chứng quan sát |
| --- | --- | --- |
| So sánh bản sao trước khi xuất | Đạt | SHA-256 trùng với tệp gốc |
| DumpConfigToFiles theo cấu trúc phân cấp | Đạt | 124 XML, 30 BSL, 5 PNG |
| CREATEINFOBASE | Đạt | Mã thoát 0 |
| LoadConfigFromFiles và UpdateDBCfg | Đạt | Configuration successfully updated |
| CheckConfig với Server, ThinClient, ExternalConnection | Đạt | No errors found, mã thoát 0 |

Nhật ký thô được giữ ngoài Git. Kiểm tra cấu hình chưa bao gồm thao tác giao diện, quyền thực tế, in biểu mẫu hay chạy dữ liệu mô phỏng.

## Kiểm tra lại hoàn trả, tài xế và tái lập

**31/12/2026 · Windows · 1C:Enterprise Training 8.3.25.1560 · UTC+7.** TC-07, TC-10 và TC-15 đều đạt khi chạy lại từ commit cục bộ `60c277a`. Lượt này chỉ đánh giá ba nhóm, không thay tỷ lệ của lần chạy đầu.

Trước commit, dùng bản clone sạch tại `0d8d32553f9122fc6428952c999f4c6c7e07f03f`. Áp dụng riêng phần chênh lệch src/cf vào thư mục tạm ngoài clone. SHA-256 của bản vá từ `git diff --binary HEAD -- src/cf` là `805196C4D3AABCD67164B87E1FD25733AA7254E8E3A63A7579E4ABA3F82DC136`. Designer kiểm tra cấu hình chưa gắn công cụ thử. Bản thử khác dùng OnStart và thủ tục BSL tạm trong DemoData. Chứng từ và báo cáo chạy trên infobase tệp riêng, dữ liệu giả. Điều phối viên kiêm quản trị chuẩn bị và đối soát. Tài khoản Driver đăng nhập độc lập qua thin client. Kiểm tra lời gọi nghiệp vụ phía máy chủ, chưa thao tác toàn bộ giao diện.

| Biến thể | Trạng thái | Đối chiếu khi chạy lại | Bằng chứng |
| --- | --- | --- | --- |
| TC-07.A | Passed | Nhận và trả cùng ngày, lưu giờ và lý do, phát sinh Shipment.OrderReturned, không tạo chặng sau, số dư 0. Hóa đơn bị từ chối. | [Hoàn trả](evidence/v0_9_0/tc_07/tc_07_retest.txt) |
| TC-07.B | Passed | Tắt AllowReturns hoặc bỏ lý do đều chặn ghi, số dư vẫn 1. | [Kiểm tra từ chối](evidence/v0_9_0/tc_07/tc_07_retest.txt) |
| TC-10.A | Passed | A2 bị từ chối, chưa có vận đơn. A1 nhận được đúng một vận đơn, số dư 1. | [Tài xế](evidence/v0_9_0/tc_10/tc_10_retest.txt) |
| TC-10.B | Passed | Driver chưa gắn nhân viên nhận thông báo từ chối có kiểm soát. Đơn vẫn chờ, 0 vận đơn. | [Chưa ánh xạ](evidence/v0_9_0/tc_10/tc_10_retest.txt) |
| TC-15.A | Passed | Hai chặng giao và một lượt trả, một hóa đơn 2.025.000 VND. Báo cáo hàng mở về 0 ngay tại giây hoàn trả. | [Clone sạch](evidence/v0_9_0/tc_15/tc_15_clean_clone.txt) · [Trước commit](evidence/v0_9_0/tc_15/tc_15_retest.txt) |

Lần xác nhận cuối dùng `git clone --no-local` từ nhánh cục bộ tại `60c277a1634e631680b15cb545efb2c8281a5b15`. Nạp trực tiếp src/cf từ clone vào infobase rỗng, kiểm tra ba ngữ cảnh rồi gắn công cụ thử từ thư mục ngoài clone. Không áp dụng bản vá. [Nhật ký sáu bước](evidence/v0_9_0/tc_15/tc_15_clean_clone.txt) ghi hai đơn, các phiên Driver, bảng in, hai lượt giao, một lượt trả và ba báo cáo. Thư mục clone sạch trước và sau khi chạy.

Xem [thiết kế và số liệu 8/64 đơn](demo_experiments.md) để kiểm tra báo cáo theo tuyến, xe, nhân viên và điểm trung chuyển. TC-11 vẫn bị giới hạn phiên ở lần chạy trước. TC-03.F và TC-04.E chưa được xử lý ở bản này. Xem lượt kiểm thử sau v0.9.0 ở đầu biên bản.

## Lịch sử kiểm thử trước sửa

**Ngày 31/12/2026 (UTC+7) · 11 Passed, 3 Failed, 1 Blocked.** Đã có kết luận cho 14/15 nhóm. Tỷ lệ đạt 11/14 = 78,57%. TC-11 chưa chạy được đồng thời. Chưa đủ điều kiện nghiệm thu.

### Phạm vi và cách đọc

- Windows, 1C:Enterprise Training 8.3.25.1560, infobase tệp riêng. TC-01 đến TC-14 dùng nền `b16869d` với [FreightRates](../src/cf/CommonModules/FreightRates/Ext/Module.bsl) chưa commit, SHA-256 `468FD96543FDEB28BF89F7E593B58577AB414D4D7BA01D007EF02C8E739E4F71`. Designer nạp, cập nhật và kiểm tra Server, ThinClient, ExternalConnection thành công. TC-15 dùng commit sạch, chưa có sửa đổi tính cước.
- Dùng [dữ liệu và kỳ vọng](test_cases.md) ngày D = 12/10/2026, X = V1, Y = V2. Ngày chứng từ khác đồng hồ phiên. Log dùng định dạng en_US. Mỗi tệp gộp trích đoạn từ các lượt độc lập, mã chứng từ có thể lặp giữa các infobase.
- Bản sao thử gọi BSL qua OnStart và DemoData tạm. Lượt kiểm tra đối tượng dùng cơ sở chưa phân người dùng hoặc SystemAdministrator kiêm Dispatcher. TC-10 dùng Driver, TC-13 chạy bổ sung bằng OrderIntakeClerk trên thin client. Không suy ra quyền giao diện từ các lượt quản trị. TC-14 kiểm tra quy tắc ghi bằng BSL, chưa xác minh riêng giao diện tiếp nhận và số bản ghi trước/sau từng lượt. TC-09 đọc ô mẫu in trong bộ nhớ.
- Trạng thái phản ánh hành vi nghiệp vụ đã quan sát ở lớp BSL. TC-12 đánh giá thu thập số liệu. Trong 56 biến thể có 48 Passed, 5 Failed, 3 Blocked. Hai sai lệch TC-03.F và TC-04.E chỉ đối chiếu đề xuất, không quyết định kết quả nhóm theo [kế hoạch](test_plan.md). 54 biến thể chính gồm 48 Passed, 3 Failed, 3 Blocked.

### Kết quả theo nhóm

| Nhóm | Trạng thái | Biến thể và bằng chứng |
| --- | --- | --- |
| TC-01 | Passed | [A–D · log](evidence/v0_9_0/tc_01/tc_01_boundaries.txt) |
| TC-02 | Passed | [A–B · log](evidence/v0_9_0/tc_02/tc_02_effective_date.txt) |
| TC-03 | Passed | [A–F · log](evidence/v0_9_0/tc_03/tc_03_assignment.txt) |
| TC-04 | Passed | [A–E · log](evidence/v0_9_0/tc_04/tc_04_conflicts.txt) |
| TC-05 | Passed | [A–E · log](evidence/v0_9_0/tc_05/tc_05_transfer.txt) |
| TC-06 | Passed | [A–D · log](evidence/v0_9_0/tc_06/tc_06_delivery.txt) |
| TC-07 | Failed | [A–B · log](evidence/v0_9_0/tc_07/tc_07_return.txt) |
| TC-08 | Passed | [A–C · log](evidence/v0_9_0/tc_08/tc_08_billing.txt) |
| TC-09 | Passed | [A–C · log](evidence/v0_9_0/tc_09/tc_09_payment.txt) |
| TC-10 | Failed | [A–B · log](evidence/v0_9_0/tc_10/tc_10_driver.txt) |
| TC-11 | Blocked | [A–C · log](evidence/v0_9_0/tc_11/tc_11_sessions.txt) |
| TC-12 | Passed | [A · log](evidence/v0_9_0/tc_12/tc_12_timings.txt) |
| TC-13 | Passed | [A–G · log](evidence/v0_9_0/tc_13/tc_13_inputs.txt) |
| TC-14 | Passed | [A–H · log](evidence/v0_9_0/tc_14/tc_14_route.txt) |
| TC-15 | Failed | [A · log](evidence/v0_9_0/tc_15/tc_15_rebuild.txt) |

### Nhật ký theo biến thể

| Mã | Trạng thái | Quan sát |
| --- | --- | --- |
| TC-01.A | Passed | 99 / 99,99 / 100 / 199,99 / 200 kg cho 9.900 / 9.999 / 15.000 / 29.999 / 40.000 VND. |
| TC-01.B | Passed | 99,99 km cho 49.995 VND. 100 km báo thiếu giá. |
| TC-01.C | Passed | 1.999,99 kg cho 399.998 VND. 2.000 kg thiếu giá. |
| TC-01.D | Passed | Bậc 4 trùng hai bậc bị từ chối, cước cũ vẫn 25.000. Mẫu giá lỗi độc lập cũng bị từ chối. |
| TC-02.A | Passed | 23:59:59 ngày D−1 cho 15.000, 00:00:00 ngày D cho 25.000. |
| TC-02.B | Passed | Ngày 10/10 trước kỳ đầu, đơn không lưu được. |
| TC-03.A | Passed | 999,99 kg ghi sổ, xe đang đi. |
| TC-03.B | Passed | 600 + 400 kg ghi sổ thành công. |
| TC-03.C | Passed | 1.000,01 và 1.001 kg bị chặn. Kiểm tra ca sau lần đầu cho kết quả rảnh. |
| TC-03.D | Passed | Từ chối đơn trùng ở dòng 2. |
| TC-03.E | Passed | Báo thiếu xe, nhân viên, ca và dòng đơn ở bốn lần ghi riêng. |
| TC-03.F | Failed | Đề xuất. Sửa 350 thành 450 kg thành công, phiếu vẫn ghi sổ ở 1.050 kg. |
| TC-04.A | Passed | Cùng A1 khác ca hoặc ngày kế tiếp đều ghi được. |
| TC-04.B | Passed | Cùng A1, ngày và ca bị chặn. |
| TC-04.C | Passed | Xe đang đi bị chặn dù đổi tài xế. |
| TC-04.D | Passed | Danh mục Maintenance và Inactive đều bị chặn. |
| TC-04.E | Failed | Đề xuất. Danh mục Active, sổ Inactive. Ghi sổ thành công và đổi sổ thành InTransit. |
| TC-05.A | Passed | Nhận 08:00, liên kết phiếu đúng, đơn và vận đơn đang đi, số dư 1. |
| TC-05.B | Passed | B có một lượt chờ chưa phân công, X rảnh, đơn còn đang đi. |
| TC-05.C | Passed | Phiếu nháp và đơn ngoài phiếu đều bị chặn, số dư 0. |
| TC-05.D | Passed | Không hủy được phiếu đã có vận đơn, X vẫn bận. |
| TC-05.E | Passed | Ghi lại vẫn chỉ một lượt chờ tại B, số dư 1. |
| TC-06.A | Passed | Đã giao, Y rảnh, số dư 0, đủ điều kiện lập hóa đơn. |
| TC-06.B | Passed | Xe bận sau đơn đầu và rảnh sau đơn cuối. |
| TC-06.C | Passed | Bị chặn khi chặng trước chưa giao. |
| TC-06.D | Passed | 07:59:59 bị chặn, 08:00 được chấp nhận. |
| TC-07.A | Failed | Trả trong ngày bị từ chối cả khi thử lại. Đơn đang đi, số dư 1. Đối chứng nhận từ ngày trước trả được, số dư 0, không tạo chặng sau. |
| TC-07.B | Passed | Tắt hoàn trả hoặc thiếu lý do đều bị chặn, kèm lỗi giờ. Chưa ghi giờ trả. |
| TC-08.A | Passed | Hai đơn chung người gửi liên kết cùng hóa đơn Unpaid. |
| TC-08.B | Passed | Từ chối đơn chờ, đang đi, đã trả và đã lập hóa đơn. |
| TC-08.C | Passed | Từ chối khác người gửi và trùng đơn tại dòng 2. |
| TC-09.A | Passed | Paid, cước 25.000, khai báo 2.000.000, tổng 2.025.000 VND khớp mẫu in và báo cáo. |
| TC-09.B | Passed | Hai lượt giao, mỗi cặp xe và nhân viên một lượt, một dòng doanh thu. |
| TC-09.C | Passed | Chặn sửa và đánh dấu xóa, giữ liên kết và giờ thanh toán. |
| TC-10.A | Failed | Cả A2 lẫn A1 gặp lỗi đọc CurrentStaff. A1 không nhận được đơn của mình. |
| TC-10.B | Passed | Tài khoản chưa gắn nhân viên bị từ chối tại CurrentStaff, đơn còn chờ, số dư 0. Lỗi quyền chưa được xử lý. |
| TC-11.A | Blocked | Phiên thứ hai bị giới hạn kết nối, phiên đầu hết giờ, 0 phiếu ghi sổ. |
| TC-11.B | Blocked | Thiếu điều kiện mở hai phiên cùng infobase, chưa thể thử tranh ca. |
| TC-11.C | Blocked | Phiên thứ hai bị chặn, 0 hóa đơn, đơn chưa liên kết. |
| TC-12.A | Passed | Đủ 60 mẫu và ba lần đếm riêng. Chỉ đánh giá việc thu số liệu. |
| TC-13.A | Passed | Đơn hợp lệ ở trạng thái chờ, cước 25.000 VND. |
| TC-13.B | Passed | Từ chối cùng người gửi và nhận. |
| TC-13.C | Passed | Báo đúng từng bên còn thiếu. |
| TC-13.D | Passed | Từ chối 0 kg. |
| TC-13.E | Passed | −0,01 kg không giữ được giá trị âm. 0 kg bị chặn khi lưu. |
| TC-13.F | Passed | −1 VND chuyển thành 0 trước khi ghi. Dừng tại đó. Đơn riêng 0 VND có cước 25.000. |
| TC-13.G | Passed | Từ chối khách đã đánh dấu xóa ở cả hai vị trí. |
| TC-14.A | Passed | Hai chặng 20 + 30 km cho cước 25.000 VND. |
| TC-14.B | Passed | Chặn đơn trên tuyến Suspended. |
| TC-14.C | Passed | Chặn đơn trên tuyến rỗng. |
| TC-14.D | Passed | Chặn chặng không nối tiếp tại B. |
| TC-14.E | Passed | Chặn số thứ tự trùng. |
| TC-14.F | Passed | Chặn cả bắt đầu từ 2 và khuyết thứ tự. |
| TC-14.G | Passed | Chặn chặng 0 và −1 km. |
| TC-14.H | Passed | Chặn chặng có điểm đầu trùng điểm cuối. |
| TC-15.A | Failed | Nạp sạch, kiểm tra cấu hình và giao thành công. Trả trong ngày thất bại, số dư còn 1. |

### Sai lệch cần tái kiểm

1. **TC-07 và TC-15 · Major.** Nhận hàng rồi trả có lý do trong cùng ngày. Kỳ vọng Returned và số dư 0. Thực tế ReturnTime chỉ giữ ngày, trở về 00:00 trước PickupTime nên ghi sổ thất bại. Mẫu nhận từ ngày trước ghi được sự kiện `Shipment.OrderReturned`. Cần đánh giá chuyển trường sang ngày giờ, xử lý dữ liệu cũ và thử lại cả hai mốc. TC-15 dựng từ clone sạch, chạy trên bản sao có mã thử bằng quản trị kiêm điều phối. Đơn 00000000001 đã giao, đơn 00000000002 còn trên đường. Chưa xác nhận đủ từng vai trò của bước 3.
2. **TC-10 · Critical.** Giao cho A1 rồi thử A2, A1 và tài khoản chưa ánh xạ. Cả ba lỗi tại [TrackingServices](../src/cf/CommonModules/TrackingServices/Ext/Module.bsl) dòng 10. TC-10.B chỉ đạt điều kiện ngăn nhận thay. Cần kiểm tra quyền đọc tham số phiên CurrentStaff và ánh xạ người dùng, sau đó thử lại với quyền tối thiểu.
3. **TC-11 · Blocked.** Hai lần thử tranh xe và hóa đơn đều gặp giới hạn kết nối của Training trước khi ghi. Chạy lại A–C với hai phiên độc lập cùng infobase hỗ trợ nhiều kết nối. Không dùng kiểm tra tuần tự để kết luận về khóa.
4. **TC-03 và TC-04.** Xem [rà soát phân công](../docs/technical/assignment_review.md) về sửa tải, xung đột trạng thái, tài nguyên đã đánh dấu xóa và khóa khi ghi sổ.
5. **TC-13.** Lượt Clerk dừng trước khi ghi giá trị đã chuẩn hóa. Lượt độc lập ép lưu giá trị khai báo đã đổi cho thấy lưu được 0. Nếu cần báo lỗi riêng cho số âm phải kiểm tra trước chuẩn hóa. TC-09 khớp mã hiện tại, [chính sách khoản thu](../docs/decisions/adr_002_invoice_amount_policy.md) vẫn chờ duyệt.

### TC-12 · Chi phí ghi sổ

| Số đơn 1 kg | Số mẫu | Trung vị (ms) | p95 (ms) | Lời gọi Query.Execute trong DispatchRules |
| --- | --- | --- | --- | --- |
| 10 | 20 | 110 | 120 | 31 |
| 100 | 20 | 895 | 1.058 | 301 |
| 500 | 20 | 6.675 | 11.548 | 1.501 |

Đo thời gian ghi sổ, hủy ghi sổ giữa các lượt, loại phần chuẩn bị. Trung vị lấy trung bình mẫu thứ 10 và 11 sau sắp xếp, p95 lấy mẫu thứ 19. Đếm lời gọi tường minh ở bản sao riêng, chưa đo tổng SQL nền tảng. Máy có hoạt động thử khác, chưa có ngưỡng tốc độ được duyệt.
