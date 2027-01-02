# Rà soát ghi sổ phân công

Bản vá sau `9693a6f` sửa TC-03.F và TC-04.E trong Order và Assignment. Xem [kiểm thử đối chứng](../../qa/test_results.md). Không đổi metadata, phân quyền hoặc biểu mẫu.

## Bản làm việc v0.9.3

[CheckConfig đã đạt](../../qa/test_results.md#kiểm-tra-cấu-hình-v093). Các [ca tuần tự](../../qa/test_results.md#vòng-dự-kiến-v093) cho những hành vi dưới đây đạt ngày 2027-01-03. Tranh chấp giữa hai phiên (TC-11) chưa được kiểm tra.

| Ca | Cách xử lý |
| --- | --- |
| TC-03.F–G | `Order` khóa đơn khi đổi khối lượng hoặc tuyến. Nếu còn phiếu mở, hệ thống từ chối ghi và chỉ rõ trường cần sửa. |
| TC-03.H | [RouteSegment](../../src/cf/Catalogs/RouteSegment/Ext/ObjectModule.bsl) khóa độc quyền tuyến khi thay đổi cấu trúc chặng. Khi chuyển chặng sang tuyến khác, kiểm tra cả hai tuyến. Phiếu mở chặn thay đổi. Ghi sổ phân công dùng khóa chia sẻ trên tuyến. |
| TC-04.F, TC-06.B | [DispatchRules](../../src/cf/CommonModules/DispatchRules/Ext/Module.bsl) đối chiếu từng dòng phiếu với vận đơn cùng đơn và chặng khi trả xe tự động hoặc thủ công. Đơn chưa nhận vẫn giữ xe. |
| TC-04.G–I | Hủy ghi sổ chỉ trả xe đang `InTransit` khi không có phiếu mới hơn. Khi ghi sổ, kiểm tra lại dấu xóa của xe và nhân viên sau khi khóa. |

## Điều kiện đã có

[ValidateAssignment](../../src/cf/Documents/Assignment/Ext/ObjectModule.bsl) kiểm tra chặng, ca, dòng trống và đơn trùng ngay khi ghi. Bản nháp được phép thiếu tài nguyên. Khi ghi sổ, hàm kiểm tra tính sẵn sàng của từng đơn và cộng khối lượng dòng hợp lệ. Dòng lỗi đã đặt `Cancel = True` nên tổng tạm không được dùng để cho phép ghi sổ.

[IsStaffBusy](../../src/cf/CommonModules/DispatchRules/Ext/Module.bsl) lọc phân công đã ghi sổ theo nhân viên, cùng ngày từ đầu đến cuối ngày và cùng ca, loại trừ tham chiếu hiện tại. TC-04 chứng minh hai tình huống tuần tự. Chưa có kết luận cho hai phiên ghi cùng lúc.

## Kiểm soát khi ghi ở v0.9.2

[Order](../../src/cf/Documents/Order/Ext/ObjectModule.bsl) chỉ lấy khóa riêng khi khối lượng của đơn đã lưu thay đổi. Sau khi khóa, IsOrderInPostedAssignment kiểm tra phiếu đã ghi sổ còn giữ xe theo IsAssignmentOpen. Chỉ cần một phiếu đang mở để từ chối thay đổi. Quy tắc đóng băng sau nhận hàng vẫn áp dụng.

Assignment khóa tập đơn theo Ref, lấy khóa chia sẻ trên danh mục xe và khóa độc quyền theo xe trên sổ vận hành trước khi cộng tải và kiểm tra điều kiện. Phân biệt xe chưa có bản ghi với bản ghi có trạng thái rỗng bằng Selected(). Chỉ ghi InTransit sau khi kiểm tra thành công. Luồng giải phóng xe giữ nguyên.

Sau v0.9.1, `LockPostingResources` thêm khóa độc quyền trên `Catalog.DeliveryStaff` theo `Ref` trong cùng lần lấy khóa. Hai phiếu cùng nhân viên dùng chung khóa ngay cả khi lịch còn trống. Sau khi lấy khóa, `IsStaffBusy` mới xét ngày và ca. Hai ca khác nhau của cùng người có thể phải chờ nhau đến khi giao dịch trước kết thúc. [Kết quả kiểm thử](../../qa/test_results.md) mới xác nhận hành vi tuần tự.

## Rủi ro ghi nhận trước bản vá

| Ưu tiên | Quan sát | Đề xuất và điều kiện thử lại |
| --- | --- | --- |
| P0 | Xe tải 1.000 kg nhận đúng tải. Đơn đang chờ vẫn sửa được khối lượng sau khi ghi sổ. | Khi đơn nằm trong phân công đã ghi sổ còn hiệu lực, khóa các trường ảnh hưởng tải và tuyến hoặc bắt buộc hủy phân công hợp lệ trước khi sửa. TC-03.F đã sửa 350 thành 450 kg trong lô 600 + 350, tổng thành 1.050 kg. Khi thử lại, yêu cầu giữ nguyên 950 kg. |
| P0 | Kiểm tra ở BeforeWrite và cập nhật trạng thái xe ở Posting là hai bước. TC-11 bị chặn. | Trong giao dịch ghi sổ, khóa theo xe, nhân viên và các đơn theo thứ tự cố định. Đọc lại và kiểm tra sau khi lấy khóa. Dùng cùng thứ tự ở đường sửa đơn, hủy ghi sổ và giải phóng xe. Kiểm thử trên môi trường cho phép hai phiên. |
| P1 | Xe hoặc nhân viên đánh dấu xóa vẫn được nhận qua API. Danh mục xe Maintenance bị chặn nhưng sổ Inactive hoặc Maintenance với danh mục Active được chấp nhận. | Kiểm tra DeletionMark của cả hai. Yêu cầu danh mục Active và sổ Active. Phân biệt xe chưa từng có bản ghi với bản ghi lỗi. Chốt chính sách cho xe mới trước khi áp dụng. |
| P1 | So sánh tổng tải hiện đúng tại thời điểm ghi sổ. | Yêu cầu từng khối lượng và tải trọng dương, cộng đúng một lần mỗi đơn, không làm tròn kg trước so sánh. Khi quá tải, thông báo tổng, tải trọng và phần vượt. |
| P2 | TC-12 ghi nhận 3N + 1 lần gọi Query.Execute trong DispatchRules với lô N đơn chặng đầu. | Truy vấn theo tập tham chiếu, đối chiếu đủ số dòng và trạng thái từng đơn, giữ thông báo theo số dòng. Đo lại cùng cỡ lô trước khi kết luận cải thiện. |

## Trình tự đề xuất cho phần còn lại

1. Kiểm tra dữ liệu bắt buộc và trùng trong bảng đơn. Nếu thiếu dữ liệu thì không đọc thuộc tính của tham chiếu rỗng.
2. Ở thời điểm ghi sổ, lấy khóa theo tài nguyên chung. Khóa theo nhân viên có thể rộng hơn một ca. Nếu cần khóa theo ngày và ca, phải xác minh trường khóa được hỗ trợ trước khi thiết kế. Không chỉ khóa Ref của chứng từ mới.
3. Đọc lại trạng thái, tổng tải và ca đang dùng. Kiểm tra `TotalWeight > Vehicle.LoadCapacity`, giữ trường hợp bằng tải. Chỉ ghi trạng thái InTransit khi toàn bộ điều kiện đạt.
4. Khi hủy, kiểm tra vận đơn và phân công mới hơn trước khi chuyển xe về Active. Với lỗi, đối chiếu không có bản ghi dở dang.

## Phạm vi bằng chứng

[Kiểm tra tải trọng](../../qa/evidence/v0_9_0/tc_03/tc_03_assignment.txt) · [Xung đột ca](../../qa/evidence/v0_9_0/tc_04/tc_04_conflicts.txt) · [Hai phiên](../../qa/evidence/v0_9_0/tc_11/tc_11_sessions.txt) · [Hiệu năng](../../qa/evidence/v0_9_0/tc_12/tc_12_timings.txt)

Các ca bổ sung dùng dữ liệu giả qua BSL. Khi đo số truy vấn, bản thử riêng đếm lời gọi tường minh trong DispatchRules. Con số này không bao gồm lượt đọc ngầm của nền tảng hoặc số câu SQL thực thi trong cơ sở dữ liệu.
