# Ma trận phân quyền

Mỗi cột mô tả một vai trò riêng trong [Rights.xml của từng vai trò](../../src/cf/Roles). Bảng chọn chín quyền cấp đối tượng. Quyền hiệu lực của tài khoản nhiều vai trò cần kiểm tra trong ứng dụng.

- **R** đọc, **I** thêm, **U** cập nhật, **D** xóa trực tiếp.
- **P** ghi sổ, **X** hủy ghi sổ, **A** sử dụng, **V** xem, **E** sửa trên giao diện.
- **—** không thấy quyền nào trong chín quyền trên được bật trực tiếp. Quyền đánh dấu xóa, quyền từng trường và lệnh riêng nằm ngoài bảng.

| Đối tượng | Accountant | Director | Dispatcher | Driver | OrderIntakeClerk |
| --- | --- | --- | --- | --- | --- |
| AccumulationRegister.ShipmentStatusByPoint | — | — | RV | — | — |
| Catalog.Customer | RV | RIUDVE | RV | RV | RIUVE |
| Catalog.DeliveryStaff | — | RIUDVE | RV | RV | — |
| Catalog.Route | RV | RIUDVE | RIUVE | RV | RV |
| Catalog.RouteSegment | RV | RIUDVE | RIUVE | RV | RV |
| Catalog.TransshipmentPoint | RV | RIUDVE | RIUVE | RV | RV |
| Catalog.Vehicle | — | RIUDVE | RIUVE | RV | — |
| Constant.AllowReturns | RUV | — | RV | RV | — |
| DataProcessor.BulkAssignment | — | AV | AV | — | — |
| Document.Assignment | — | RIUPXVE | RIUPXVE | RV | — |
| Document.Invoice | RIUVE | RIUVE | — | — | — |
| Document.Order | RV | RIUVE | RUVE | RV | RIUVE |
| Document.WaybillDetail | — | RIUPXVE | RIUPXVE | RV | — |
| InformationRegister.FreightRateTable | RV | RUVE | RV | — | RV |
| InformationRegister.VehicleOperationalStatus | — | RUVE | RV | — | — |
| Report.GoodsAtTransshipmentPoints | — | AV | AV | — | — |
| Report.RevenueByRoute | AV | AV | — | — | — |
| Report.VehicleAndStaffPerformance | — | AV | AV | — | — |
| Subsystem.CustomerService | V | V | V | V | V |
| Subsystem.Dispatching | V | V | V | V | V |
| Subsystem.Enterprise | V | V | V | V | V |
| Subsystem.Finance | V | V | V | V | V |
| Subsystem.ShipmentTracking | V | V | V | V | V |

[SystemAdministrator](../../src/cf/Roles/SystemAdministrator/Ext/Rights.xml) đặt setForNewObjects, setForAttributesByDefault và independentRightsOfChildObjects thành true. Tệp không liệt kê từng đối tượng nên cần xác minh quyền quản trị thực tế bằng phiên riêng.

## Tài xế thao tác bằng cách nào?

1. [SessionModule](../../src/cf/Ext/SessionModule.bsl) tìm nhân viên chưa đánh dấu xóa theo UserName. Không tìm thấy thì CurrentStaff là tham chiếu rỗng.
2. [Driver](../../src/cf/Roles/Driver/Ext/Rights.xml) giới hạn đọc phân công theo DeliveryStaff và vận đơn theo Assignment.DeliveryStaff. Quyền xem phân hệ không cấp quyền sửa chứng từ.
3. [Biểu mẫu phân công](../../src/cf/Documents/Assignment/Forms/DocumentForm/Ext/Form/Module.bsl) gọi [TrackingServices.ChangeWaybillStatus](../../src/cf/CommonModules/TrackingServices/Ext/Module.bsl). Hàm kiểm tra vai trò trước khi bật chế độ đặc quyền. Chỉ Dispatcher, Director và Driver được tiếp tục. Với tài xế không kiêm điều phối hoặc giám đốc, máy chủ đọc CurrentStaff sau khi bật đặc quyền và từ chối nếu chưa ánh xạ hoặc không khớp người được giao. Không cấp thêm quyền đọc hoặc ghi trực tiếp cho Driver.

## Kiểm tra đề xuất

Chạy [TC-10](../../qa/test_plan.md) bằng hai tài khoản chỉ có Driver. Ghi riêng trường hợp vận đơn bị ẩn và trường hợp thao tác bị từ chối. Thử thêm tài khoản chưa gắn nhân viên. Với Accountant, kiểm tra quyền lập hóa đơn và thay đổi AllowReturns ở hai bước riêng. [TC-10](../../qa/test_results.md) đã xác minh lệnh nhận hàng qua ba phiên Driver. Những quyền còn lại trong ma trận cần xác minh riêng.
