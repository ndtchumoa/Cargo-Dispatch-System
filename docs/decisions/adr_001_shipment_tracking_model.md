# ADR-001 · Theo dõi vận chuyển theo chặng

**Trạng thái:** Implemented. Đây là mô tả hồi cứu từ cấu hình, chưa có biên bản phê duyệt thiết kế ban đầu.

## Bối cảnh

Đơn đi A → B → C có thể đổi xe ở B. Điều phối viên cần biết chặng nào vừa kết thúc, đơn nào đang chờ và ai chịu trách nhiệm vận chuyển tiếp.

## Các phương án đối chiếu

| Phương án | Lợi ích | Hạn chế |
| --- | --- | --- |
| Chỉ lưu trạng thái đơn | Ít đối tượng cần cập nhật | Khó tách trạng thái từng chặng và phân công |
| Lưu từng vận đơn và tính vị trí khi truy vấn | Truy được lịch sử | Mỗi báo cáo phải xác định chặng đang mở |
| Lưu vận đơn và ghi biến động sổ | Có lịch sử và số dư để đối chiếu | Cần kiểm soát việc ghi lặp và chuyển trạng thái |

Các phương án là phân tích hiện tại, không xác nhận nhóm ban đầu đã cân nhắc từng phương án.

## Quyết định thể hiện trong cấu hình

Mỗi cặp đơn và chặng có một `WaybillDetail`. [Mô-đun vận đơn](../../src/cf/Documents/WaybillDetail/Ext/ObjectModule.bsl) ghi biến động `ShipmentStatusByPoint`. [WaybillCascade](../../src/cf/CommonModules/WaybillCascade/Ext/Module.bsl) xử lý sau khi ghi và kiểm tra vận đơn kế tiếp trước khi tạo bản chờ. [OrderRules](../../src/cf/CommonModules/OrderRules/Ext/Module.bsl) kiểm tra điều kiện kết thúc đơn.

## Lý do và hệ quả

Tách trạng thái chặng khỏi đơn giúp A1 bàn giao tại B mà chưa phát sinh quyền lập hóa đơn. Báo cáo có thể phân biệt hàng chờ và hàng đang di chuyển. Đổi lại, cần đối chiếu trạng thái đơn, vận đơn và số dư sau mỗi lần chuyển tiếp.

## Kiểm chứng

Theo [TC-05 và TC-06](../../qa/test_plan.md), tại B phải có đúng một bản chờ, tại C số dư về 0. Cần bổ sung phép thử hai phiên cùng đóng một chặng. TC-11 hiện chỉ bao gồm tranh chấp xe và hóa đơn.
