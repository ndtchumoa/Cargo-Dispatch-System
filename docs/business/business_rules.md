# Quy tắc nghiệp vụ

Các quy tắc dưới đây mô tả mã tại `5b9176b`. Cột cuối dẫn đến [kịch bản kiểm thử](../../qa/test_plan.md) hoặc nêu trường hợp cần bổ sung. Trạng thái thực thi nằm trong [biên bản](../../qa/test_results.md).

| Mã | Điều kiện và hành vi | Kiểm tra |
| --- | --- | --- |
| BR-01 | [Order](../../src/cf/Documents/Order/Ext/ObjectModule.bsl) mới phải ở PendingProcessing. Người gửi và nhận khác nhau, còn hiệu lực. Khối lượng dương, giá trị khai báo không âm. | [TC-13](../../qa/test_plan.md#tc-13) |
| BR-02 | [FreightRates](../../src/cf/CommonModules/FreightRates/Ext/Module.bsl) kiểm tra tuyến có chặng, số thứ tự liên tục từ 1, chiều dài dương, điểm đầu khác điểm cuối và nối đúng điểm giữa hai chặng. Đơn mới dùng tuyến Active. | [TC-14](../../qa/test_plan.md#tc-14) |
| BR-03 | Tra giá theo ngày trên cả hai khoảng khối lượng và cự ly, gồm cận dưới và loại cận trên. Phải khớp đúng một mức. Làm tròn khối lượng × tổng chiều dài × đơn giá tới số nguyên. | TC-01, TC-02 |
| BR-04 | [Assignment](../../src/cf/Documents/Assignment/Ext/ObjectModule.bsl) không nhận dòng trùng đơn. Khi ghi sổ cần có xe, nhân viên, ca và ít nhất một đơn. Tổng tải được bằng sức chở, không được vượt. Không thay đổi khối lượng đơn thuộc phân công đang mở. | TC-03 |
| BR-05 | Xe phải Active trong danh mục. Nếu đã có bản ghi vận hành thì trạng thái cũng phải Active. Bản ghi có trạng thái trống không hợp lệ. Nhân viên không được trùng ca. [DispatchRules](../../src/cf/CommonModules/DispatchRules/Ext/Module.bsl) nhận MorningShift hoặc AfternoonShift. | TC-04, TC-11 |
| BR-06 | Chặng đầu yêu cầu đơn đang chờ. Chặng sau yêu cầu chặng trước đã giao. Không phân lại đơn trên cùng chặng đã xử lý. Phân công đã có vận đơn tham chiếu không được hủy ghi sổ. | TC-05 và thử hủy ghi sổ. |
| BR-07 | [TrackingServices](../../src/cf/CommonModules/TrackingServices/Ext/Module.bsl) kiểm tra phân công đã ghi sổ, đơn thuộc phân công và quyền của người thực hiện. Lần nhận đầu tạo vận đơn InTransit. | TC-10 |
| BR-08 | [WaybillDetail](../../src/cf/Documents/WaybillDetail/Ext/ObjectModule.bsl) chờ chưa có phân công hay giờ nhận. Sau khi nhận, không đổi phân công hoặc giờ nhận. Thời gian giao hoặc hoàn trả không sớm hơn lúc nhận. | TC-05, TC-06 và thử đảo giờ. |
| BR-09 | [WaybillCascade](../../src/cf/CommonModules/WaybillCascade/Ext/Module.bsl) chỉ tạo vận đơn chờ kế tiếp khi chưa tồn tại. [OrderRules](../../src/cf/CommonModules/OrderRules/Ext/Module.bsl) kiểm tra đủ chặng đã giao và không còn chặng mở trước khi hoàn tất. | TC-05, TC-06 |
| BR-10 | Trả hàng từ InTransit cần AllowReturns và lý do. Ghi ReturnTime, chuyển đơn Returned, ghi sự kiện Shipment.OrderReturned. | TC-07 |
| BR-11 | [Invoice](../../src/cf/Documents/Invoice/Ext/ObjectModule.bsl) mới ở Unpaid, có ít nhất một đơn. Các đơn giao đủ, cùng người gửi, không trùng, chưa thuộc hóa đơn khác. | TC-08, TC-11 |
| BR-12 | Hóa đơn đã thanh toán được bảo vệ khỏi sửa hoặc xóa. [InvoiceServices](../../src/cf/CommonModules/InvoiceServices/Ext/Module.bsl) cộng ShippingFee và DeclaredValue cho từng đơn. | TC-09 |

## Điểm cần quyết định

Với 100 kg, 50 km và đơn giá 5, cước là 25.000. Nếu giá trị khai báo là 2.000.000 thì tổng theo mã hiện tại là 2.025.000. Cần chủ nghiệp vụ xác nhận khoản phải thu trước khi chốt TC-09. Chưa có quyết định thay đổi công thức.

Kiểm tra trùng khi ghi tuần tự chưa đủ chứng minh hai phiên không xung đột. TC-11 cần hai phiên thật, cùng dữ liệu đầu vào và đối chiếu số bản ghi sau khi cả hai kết thúc.
