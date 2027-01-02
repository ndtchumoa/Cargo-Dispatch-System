# Kịch bản kiểm thử

## Phạm vi v0.9.3

Chốt commit ứng viên, môi trường, phạm vi yêu cầu và cách xử lý đơn chưa nhận trên phiếu nhiều đơn trước khi chạy. Dùng [ma trận bổ sung](traceability_matrix.md) để phân biệt kỳ vọng đề xuất với quy tắc đã duyệt.

1. Kiểm tra sớm khả năng mở hai phiên. Chạy TC-03.F–H, TC-04.E–I, TC-05 và TC-06 để xác định thời điểm được sửa đơn và trả xe.
2. Chạy TC-11.A–F trên dữ liệu mới cho từng cặp. Hoàn tất các ca còn lại trong bộ 56 cũ, kể cả TC-12.A. Đối chiếu TC-09.A theo hành vi hiện hành, giữ FR-11 chờ quyết định.
3. Dựng mới theo TC-15.A và phục hồi theo TC-16.A trên hai môi trường riêng. Tổng hợp 66 mã duy nhất, kể cả các ca đã chạy ở bước trước.

## Hướng dẫn chung

Mở [bảng kiểm thử theo từng tình huống](test_cases.md) để xem điều kiện đầu vào, bước thực hiện và kết quả mong đợi. Ghi mã biến thể vào phần ghi chú của nhóm tương ứng.

Dựng [dữ liệu nền](../docs/guides/setup.md). Khôi phục trạng thái đầu cho các ca độc lập. Chạy TC-05 và TC-06 nối tiếp. Với mọi thao tác bị chặn, kiểm tra lại chứng từ và sổ sau khi tải lại màn hình.

## Phạm vi và ưu tiên đề xuất

Đối chiếu [ca sử dụng](../docs/business/use_cases.md) và [quy tắc nghiệp vụ](../docs/business/business_rules.md). Mỗi dòng dưới đây nêu mục tiêu và điều kiện đầu. Bảng thực hiện tiếp theo ghi dữ liệu, thao tác và trạng thái cần kiểm tra. Mức ưu tiên phục vụ lập kế hoạch.

| Ca | Mục tiêu | Truy vết | Ưu tiên | Loại | Điều kiện đầu |
| --- | --- | --- | --- | --- | --- |
| TC-01 | Chọn đúng bậc cước | UC-01, BR-03 | High | Biên | Ba bậc giá hiệu lực D−1 |
| TC-02 | Chọn đúng ngày giá | UC-01, BR-03 | High | Biên thời gian | Giá thay đổi tại D |
| TC-03 | Bảo toàn tải trọng | UC-02, BR-04 | High | Biên, từ chối | X rảnh, tải 1.000 kg |
| TC-04 | Ngăn xung đột phân công | UC-02, BR-05 | High | Từ chối | Hai xe và hai nhân viên |
| TC-05 | Bàn giao đúng một lần | UC-03, BR-07–09 | Critical | Tích hợp | Đơn chờ trên tuyến hai chặng |
| TC-06 | Kết thúc đúng chặng | UC-04, BR-06–09 | Critical | Xuyên suốt | Tiếp tục từ TC-05 |
| TC-07 | Kiểm soát hoàn trả | UC-05, BR-10 | High | Trạng thái | Đơn riêng đang vận chuyển |
| TC-08 | Chặn hóa đơn không hợp lệ | UC-06, BR-11 | Critical | Từ chối | Các đơn ở ba trạng thái cần thử |
| TC-09 | Đối chiếu và bảo vệ hóa đơn | UC-06, UC-07, BR-12 | Critical | Tài chính | Đơn giao đủ, chưa lập hóa đơn |
| TC-10 | Giới hạn thao tác tài xế | UC-03, BR-07 | Critical | Phân quyền | Hai tài khoản Driver độc lập |
| TC-11 | Ngăn ghi trùng | UC-02, UC-06, BR-05, BR-11 | Critical | Đồng thời | Hai phiên trên cùng bản thử |
| TC-12 | Đo chi phí ghi sổ | UC-02, BR-04 | Medium | Hiệu năng | Lô đơn độc lập, đủ tải |
| TC-13 | Kiểm tra đầu vào đơn | FR-01, UC-01, BR-01 | High | Biên, từ chối | Khách hàng và bảng giá mẫu ngày D |
| TC-14 | Kiểm tra trạng thái và cấu trúc tuyến | FR-02, UC-01, BR-02 | High | Toàn vẹn, từ chối | Tuyến thử riêng cho mỗi biến thể |
| TC-15 | Tái lập từ Git | NFR-04, UC-01 đến UC-07 | Critical | Tái lập, xuyên suốt | Commit xác định, môi trường thử mới |
| TC-16 | Phục hồi và chuyển phiên bản | Bổ trợ NFR-04 | Critical | Vận hành | Bản sao thử có dữ liệu và vùng phục hồi riêng |

## Thực hiện

| ID | Thao tác | Kết quả kỳ vọng |
| --- | --- | --- |
| TC-01 | Ngày D−1 nhập 99, 100, 200 kg trên tuyến 50 km | Cước lần lượt 9.900, 15.000, 40.000. |
| TC-02 | Tính lại đơn 100 kg vào D−1 và D | Cước lần lượt 15.000 và 25.000. |
| TC-03 | Ghi sổ hai lô độc lập 600 + 400 và 600 + 401 kg trên X. Thử sửa đơn trên phiếu đang mở theo TC-03.F | Lô đầu được chấp nhận. Lô sau bị từ chối, xe vẫn rảnh trong bản thử thứ hai. Không đổi được khối lượng trên phiếu mở. |
| TC-04 | Sau khi phân X cho A1, thử Y với A1 cùng ca và X với A2 khi X đang đi. Thử thêm xe rảnh trong danh mục nhưng sổ Inactive theo TC-04.E | Chặn xung đột và giữ nguyên trạng thái vận hành không hợp lệ. |
| TC-05 | Phân X, A1 cho A → B. Nhận và giao tại B. Thử ghi lại | Chỉ một vận đơn chờ B → C, đơn tổng InTransit, báo cáo ghi nhận hàng chờ tại B. |
| TC-06 | Dùng Y, A2 đi B → C. Nhận và giao tại C | Đơn Delivered, số dư về 0, đủ điều kiện lập hóa đơn. |
| TC-07 | Trả đơn đang đi khi tắt AllowReturns, bật nhưng thiếu lý do, rồi thêm lý do | Chặn hai lần đầu. Lần cuối lưu Returned và thời gian hoàn trả. |
| TC-08 | Thử lập hóa đơn cho đơn chưa giao đủ, khác người gửi và đã có hóa đơn | Từ chối từng trường hợp, liên kết cũ giữ nguyên. |
| TC-09 | Đơn giao đủ có cước 25.000, khai báo 2.000.000. Lập hóa đơn, thanh toán, thử sửa | Theo mã hiện tại tổng là 2.025.000. Kiểm tra bản in và báo cáo, chặn sửa danh sách sau thanh toán. Ghi riêng quyết định nghiệp vụ về tổng tiền. |
| TC-10 | Đăng nhập A2 chỉ có vai trò Driver, sửa vận đơn của A1. Sau đó thử bằng A1 | A2 bị từ chối, A1 thực hiện được chuyển trạng thái hợp lệ. |
| TC-11 | Đồng bộ hai phiên ngay trước khi ghi. Thử riêng cùng xe, cùng nhân viên trong một ngày và ca với hai xe khác nhau, rồi hai hóa đơn cùng đơn | A–C chỉ có một lần thành công mỗi cặp. Với D–F, đối chiếu từng kết quả trong [bảng ca](test_cases.md). Kiểm tra lại trạng thái xe, hai chứng từ và liên kết đơn. |
| TC-12 | Thử 10, 100, 500 đơn khác nhau mỗi đơn 1 kg. Lặp 20 lần mỗi cỡ, đặt lại dữ liệu giữa lần chạy | Ghi số truy vấn, trung vị và p95 thời gian ghi. Chưa đặt ngưỡng đạt về tốc độ. |
| [TC-13](#tc-13) | Thử đơn hợp lệ, khách hàng sai và các biên giá trị. | Chỉ đơn hợp lệ được lưu ở trạng thái chờ. |
| [TC-14](#tc-14) | Thử tuyến chuẩn, ngừng hoạt động và sai cấu trúc. | Chỉ tuyến hợp lệ được dùng cho đơn mới. |
| [TC-15](#tc-15) | Dựng bản thử từ Git và chạy hai luồng thử nhanh. | Cấu hình hợp lệ, giao và trả hàng đúng, bản clone sạch. |
| [TC-16](#tc-16) | Sao lưu và phục hồi. Thử nâng cấp và quay lui ở mốc sau. | Khớp dữ liệu và phiên bản đích, cả hai luồng thử nhanh đạt. |

Lưu mã commit, phiên bản nền tảng, vai trò, dữ liệu, kết quả thực tế và bằng chứng vào [biên bản](test_results.md). Nếu môi trường giới hạn số phiên hoặc dung lượng, đánh dấu bị chặn và ghi rõ lý do.

## Hướng dẫn chi tiết cho TC-13 đến TC-16

Chỉ dùng infobase thử biệt lập được phép ghi. Mỗi biến thể của TC-13 và TC-14 bắt đầu từ dữ liệu nền sạch. Ghi số bản ghi trước và sau khi tải lại, giá trị thực tế của trường, điểm bị chặn và thông báo đã ẩn thông tin cá nhân. Chạy cả biến thể hợp lệ để loại trừ lỗi quyền hoặc thiếu bảng giá. Ghi từng biến thể trong phần ghi chú của [biên bản](test_results.md), không tính thành mã TC riêng.

### TC-13

**FR-01 · Tiếp nhận đơn.** Đăng nhập bằng `OrderIntakeClerk`. Dùng đơn mới ngày D, S gửi R, tuyến A → B → C hoạt động, 100 kg, giá trị khai báo 0 VND. Chỉ thay trường nêu trong mỗi dòng. Nhập dữ liệu, thử lưu nếu giao diện cho phép rồi mở lại danh sách đơn.

| Biến thể | Thay đổi | Kết quả mong đợi |
| --- | --- | --- |
| A | Giữ dữ liệu nền | Thêm đúng một đơn `PendingProcessing`, cước 25.000 VND, chưa liên kết hóa đơn. |
| B | Chọn S làm người nhận | Từ chối vì hai bên trùng nhau. |
| C | Lần lượt bỏ trống người gửi, người nhận trong hai lượt riêng | Mỗi lượt chặn trường bắt buộc tương ứng. |
| D | Đặt khối lượng bằng 0 kg | Từ chối vì khối lượng phải dương. |
| E | Nhập −0,01 kg | Không chấp nhận khối lượng âm. |
| F | Nhập giá trị khai báo −1 VND | Không chấp nhận giá trị âm. |
| G | Dùng khách hàng đã đánh dấu xóa làm người gửi rồi người nhận, mỗi lượt một bên | Không cho chọn hoặc không cho lưu với khách hàng này. |

Với B–G, số đơn không tăng và không phát sinh chứng từ liên quan. [Metadata Order](../src/cf/Documents/Order.xml) giới hạn hai trường số ở miền không âm. Nếu giao diện đổi dấu hoặc chuẩn hóa giá trị, ghi rõ giá trị thực sau nhập và dừng trước khi ghi giá trị đã đổi. Không suy ra rằng [kiểm tra khi lưu](../src/cf/Documents/Order/Ext/ObjectModule.bsl) đã chạy.

### TC-14

**FR-02 · Tính hợp lệ của tuyến.** Dùng tài khoản thử có quyền quản lý tuyến để chuẩn bị từng tuyến riêng. Mẫu chuẩn là `Active`, chặng 1 A → B dài 20 km, chặng 2 B → C dài 30 km. Thay đúng điều kiện cần thử. Nếu lưu được dữ liệu tuyến, dùng tài khoản tiếp nhận tạo đơn S → R ngày D, 100 kg, giá trị khai báo 0 VND trên tuyến vừa tạo.

| Biến thể | Dữ liệu tuyến | Kết quả mong đợi |
| --- | --- | --- |
| A | Tuyến chuẩn | Lưu được đơn chờ, tổng cự ly 50 km và cước 25.000 VND. |
| B | Tuyến chuẩn chuyển sang `Suspended` | Không thể chọn hoặc lưu đơn với tuyến ngừng hoạt động. |
| C | Tuyến không có chặng | Không chấp nhận tuyến rỗng cho đơn mới. |
| D | Chặng 2 bắt đầu ở điểm X1 khác B, kết thúc tại C | Từ chối vì đứt đoạn. Tạo trước điểm thử X1 khác B và C. |
| E | Hai chặng cùng số 1 | Từ chối số thứ tự trùng trong cùng tuyến. |
| F | Thử riêng dãy 2, 3 và dãy 1, 3 | Chặn tuyến không bắt đầu từ 1 hoặc bị khuyết số thứ tự. |
| G | Lần lượt đặt chiều dài chặng 2 bằng 0 và −1 km | Chặn chiều dài không dương. |
| H | Chặng 2 là B → B | Chặn chặng có điểm đầu trùng điểm cuối. |

Với B–H, không phát sinh đơn trên tuyến sai. Khi [RouteSegment](../src/cf/Catalogs/RouteSegment/Ext/ObjectModule.bsl) từ chối, kiểm tra dữ liệu chặng cũ không đổi và kết thúc lượt đó. Không tiếp tục với tuyến cũ còn hợp lệ. Nếu tuyến sai lưu được, kiểm tra bước chọn tuyến và [kiểm tra tính liên tục khi ghi đơn](../src/cf/CommonModules/FreightRates/Ext/Module.bsl). Ghi rõ lớp đã kiểm tra, không bỏ qua ràng buộc để tạo dữ liệu sai.

### TC-15

**NFR-04 · Tái lập từ Git.** Chuẩn bị quyền đọc kho, commit được duyệt, 1C:Enterprise Training 8.3.25.1560 và thư mục thử mới. Không dùng lại infobase, dữ liệu sao lưu hoặc tài khoản của môi trường gốc.

| Bước | Thực hiện | Điều kiện đạt và bằng chứng |
| --- | --- | --- |
| 1 | Theo [hướng dẫn triển khai](../docs/guides/deployment.md), clone vào nơi trống và chọn commit. | `git rev-parse HEAD` khớp commit dự kiến, `git status --porcelain` rỗng. Ghi mã commit và phiên bản nền tảng. |
| 2 | Tạo infobase trống, nạp `src/cf`, cập nhật cấu trúc và chạy CheckConfig theo [setup](../docs/guides/setup.md). | Mỗi bước trả mã 0, cập nhật thành công, không có lỗi cấu hình ở Server, ThinClient và ExternalConnection. Lưu log đã lọc. |
| 3 | Mở ứng dụng, cấu hình tài khoản thử theo [ma trận quyền](../docs/technical/permissions.md), gắn A1, A2 với đúng người dùng. Tạo danh mục và bảng giá mẫu. | Đăng nhập được theo vai trò. Tạo hai đơn riêng 100 kg ngày D, mỗi đơn có cước 25.000 VND. Ghi hai mã đơn. |
| 4 | Với đơn thứ nhất, thực hiện [luồng giao thành công](../docs/guides/user_guide.md) trên X và Y, lập hóa đơn, thanh toán giả lập và xem bản in. | Tại B có một vận đơn chờ. Tại C đơn Delivered, số dư 0. Hóa đơn Paid, tổng khớp bản in và báo cáo theo công thức của commit. |
| 5 | Với đơn thứ hai, dùng xe và ca còn trống, bật hoàn trả trên bản thử, ghi sổ phân công, nhận hàng, nhập lý do và trả hàng. Thử thêm đơn vào hóa đơn mới. | Đơn Returned có thời điểm và lý do, không còn số dư mở, không thể lập hóa đơn. Lưu bằng chứng của cả hai luồng. |
| 6 | Tạo ba báo cáo theo cùng kỳ, đối chiếu số đơn, lượt giao, lượt trả và tiền. Kiểm tra lại trạng thái Git. | Hai đơn riêng, hai lượt giao thành công và một lượt trả trong bộ mẫu cô lập. Chỉ đơn giao đủ có hóa đơn. Không phát sinh thay đổi trong bản clone. |

Chỉ ghi `Passed` khi cả sáu bước đạt trong cùng lần dựng mới. Nếu thiếu quyền, công cụ hoặc dữ liệu khiến không thể chạy, ghi `Blocked` kèm bước và lý do. Nếu kết quả thực tế sai, ghi `Failed` và giữ bằng chứng. Không dùng kết quả nạp cấu hình trước đây thay cho lần chạy này. TC-15 xác minh khả năng tái lập, không phê duyệt [chính sách tài chính](../docs/decisions/adr_002_invoice_amount_policy.md).

### TC-16

Theo [hướng dẫn sao lưu](../docs/guides/backup_recovery.md), chỉ dùng dữ liệu giả và vùng thử được duyệt. Ghi phiên bản, mã bản sao, số chứng từ từng trạng thái, số dư theo đơn và điểm, tiền theo hóa đơn trước và sau phục hồi. Đối chiếu trước khi tạo thêm dữ liệu. Ghi riêng thời gian phục hồi và kết quả [hai luồng thử nhanh](README.md). Không đưa bản sao lưu lên Git. TC-16.B–C dành cho diễn tập trước nghiệm thu.

## Đồng thời và tính toàn vẹn

- Dùng hai phiên độc lập có đủ quyền trên cùng infobase. Xác nhận mỗi thao tác chạy riêng được. Nếu phiên thứ hai không mở được, ghi `Blocked` cho ca bị ảnh hưởng kèm lỗi đã lọc. Không dùng hai lần ghi tuần tự để kết luận.
- Với mỗi biến thể TC-11, chuẩn bị dữ liệu mới, dừng cả hai ngay trước khi ghi, cho chạy cùng lúc và đổi thứ tự ưu tiên giữa các lượt. Mục tiêu 30 cặp mỗi biến thể. Lưu giờ bắt đầu, kết thúc, tài nguyên, kết quả giao dịch và thời gian chờ của từng phiên. Nếu chưa quan sát được giao dịch chồng lấn, chưa đủ bằng chứng đạt.
- Đọc lại sau khi cả hai giao dịch kết thúc. Kiểm tra phiếu, ca, xe, đơn, vận đơn, số dư và hóa đơn liên quan. Thử lại với tài nguyên hợp lệ để phát hiện khóa còn giữ. Lỗi quyền, hết hạn hoặc khóa chết không chứng minh chặn trùng đúng. Lưu mọi sai lệch dù lần sau chạy đạt.

## Đo hiệu năng

Giữ TC-12.A với 20 lượt mỗi cỡ để tái lập mốc cũ. Với TC-12.B, dùng đơn 1 kg, cùng máy và chế độ infobase. Khởi động nóng một lượt mỗi cỡ ngoài mẫu, đặt lại dữ liệu giữa các lượt, đo từ lúc yêu cầu ghi sổ đến khi giao dịch hoàn tất. Đếm riêng `Query.Execute` trong `DispatchRules`. Với TC-12.C, đo 30 cặp mỗi nhóm, tách phiên thành công và phiên bị từ chối, ghi riêng lỗi và số lần thử.

Sắp thời gian tăng dần, lấy p95 tại vị trí làm tròn lên của 0,95 × n, tức mẫu thứ 29 trong 30. Đề xuất p95 tối đa 150, 800 và 3.000 ms tương ứng 10, 100 và 500 đơn, tối đa 50 lần gọi truy vấn cho 500 đơn. Chốt ngưỡng và cách đo chờ khóa trước khi xét đạt. Nếu thiếu bộ đo, ghi rõ phần chưa đo được.
