# Từ điển dữ liệu

Bản cấu hình `5b9176b` có 58 trường do dự án khai báo trong sáu danh mục, bốn chứng từ và ba sổ. Các bảng lược bỏ thuộc tính hệ thống như Ref, Date và Posted. Riêng RouteSegment thuộc Route qua Owner. Hai cột Orders[].Order nằm trong bảng con của Assignment và Invoice.

`decimal(p,s)` có p chữ số, trong đó s chữ số sau dấu thập phân. `string(n)` dài tối đa n ký tự. Ref trỏ đến đối tượng cùng tên. Kiểu lưu trữ không thay thế [ràng buộc nghiệp vụ](../business/business_rules.md).

## Giá trị và ngữ cảnh

- [InvoiceStatus](../../src/cf/Enums/InvoiceStatus.xml) gồm Unpaid, Paid.
- [OrderStatus](../../src/cf/Enums/OrderStatus.xml) gồm PendingProcessing, InTransit, Delivered, Returned.
- [RouteStatus](../../src/cf/Enums/RouteStatus.xml) gồm Active, Suspended.
- [VehicleStatus](../../src/cf/Enums/VehicleStatus.xml) gồm Active, Maintenance, Inactive, InTransit.
- [VehicleType](../../src/cf/Enums/VehicleType.xml) gồm Truck, Container.
- [AllowReturns](../../src/cf/Constants/AllowReturns.xml) là cờ bật xử lý trả hàng. [CurrentStaff](../../src/cf/SessionParameters/CurrentStaff.xml) tham chiếu nhân viên của phiên hiện tại.
- FreightRateTable có chu kỳ ngày. VehicleOperationalStatus lưu trạng thái theo xe, không có chu kỳ. Khi điều phối, cần kiểm tra cả trạng thái danh mục và trạng thái vận hành.

## Trường theo đối tượng

### [Customer](../../src/cf/Catalogs/Customer.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Email` | string(100) | Email liên hệ |
| `Phone` | string(20) | Số điện thoại |
| `Address` | string(250) | Địa chỉ khách hàng |

### [DeliveryStaff](../../src/cf/Catalogs/DeliveryStaff.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Phone` | string(20) | Số điện thoại |
| `Email` | string(100) | Email liên hệ |
| `Address` | string(250) | Địa chỉ nhân viên |
| `UserName` | string(100) | Tên đăng nhập để xác định CurrentStaff |

### [Route](../../src/cf/Catalogs/Route.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Status` | EnumRef.RouteStatus | Chỉ tuyến Active được nhận đơn mới |

### [RouteSegment](../../src/cf/Catalogs/RouteSegment.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `SequenceNumber` | decimal(3,0) | Thứ tự chặng từ 1 |
| `StartPoint` | CatalogRef.TransshipmentPoint | Điểm đi |
| `EndPoint` | CatalogRef.TransshipmentPoint | Điểm đến |
| `Length` | decimal(10,2) | Chiều dài chặng (km) |

### [TransshipmentPoint](../../src/cf/Catalogs/TransshipmentPoint.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Address` | string(250) | Địa chỉ điểm |
| `PickupTimeStart` | dateTime | Mở cửa nhận hàng |
| `PickupTimeEnd` | dateTime | Kết thúc nhận hàng |

### [Vehicle](../../src/cf/Catalogs/Vehicle.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `VehicleType` | EnumRef.VehicleType | Loại xe |
| `Status` | EnumRef.VehicleStatus | Trạng thái danh mục |
| `LoadCapacity` | decimal(10,0) | Tải trọng tối đa (kg) |

### [Assignment](../../src/cf/Documents/Assignment.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `RouteSegment` | CatalogRef.RouteSegment | Chặng được giao |
| `DeliveryStaff` | CatalogRef.DeliveryStaff | Nhân viên thực hiện |
| `Vehicle` | CatalogRef.Vehicle | Xe phụ trách |
| `Shift` | string(50) | MorningShift hoặc AfternoonShift |
| `Comment` | string(250) | Ghi chú điều phối |
| `Orders[].Order` | DocumentRef.Order | Đơn trong danh sách chuyên chở |

### [Invoice](../../src/cf/Documents/Invoice.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Customer` | CatalogRef.Customer | Người gửi chịu hóa đơn |
| `CreatedTime` | dateTime | Lúc lập hóa đơn |
| `CompletedTime` | dateTime | Lúc ghi nhận thanh toán |
| `Status` | EnumRef.InvoiceStatus | Tình trạng thanh toán |
| `Orders[].Order` | DocumentRef.Order | Đơn được tính tiền |

### [Order](../../src/cf/Documents/Order.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Sender` | CatalogRef.Customer | Người gửi |
| `Recipient` | CatalogRef.Customer | Người nhận |
| `Route` | CatalogRef.Route | Tuyến đã chọn |
| `Weight` | decimal(15,2) | Khối lượng (kg) |
| `DeclaredValue` | decimal(15,2) | Giá trị hàng khai báo |
| `Status` | EnumRef.OrderStatus | Tiến độ toàn đơn |
| `ShippingFee` | decimal(15,2) | Cước vận chuyển |
| `Comment` | string(250) | Ghi chú đơn |
| `Invoice` | DocumentRef.Invoice | Hóa đơn liên kết nếu có |

### [WaybillDetail](../../src/cf/Documents/WaybillDetail.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Order` | DocumentRef.Order | Đơn được theo dõi |
| `RouteSegment` | CatalogRef.RouteSegment | Chặng hiện tại |
| `Assignment` | DocumentRef.Assignment | Trống khi chờ ở điểm trung chuyển |
| `PickupTime` | dateTime | Thời điểm nhận |
| `DeliveryTime` | dateTime | Thời điểm giao |
| `Status` | EnumRef.OrderStatus | Tiến độ riêng của chặng |
| `Comment` | string(250) | Lý do bắt buộc khi hoàn trả |
| `ReturnTime` | dateTime | Thời điểm hoàn trả, lưu cả ngày và giờ. Dữ liệu cũ chỉ có ngày không tự khôi phục được giờ thực tế. |

### [FreightRateTable](../../src/cf/InformationRegisters/FreightRateTable.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `WeightFrom` | decimal(10,2) | Tài nguyên · Cận dưới khối lượng (kg), lấy bằng |
| `WeightTo` | decimal(10,2) | Tài nguyên · Cận trên khối lượng (kg), loại bằng |
| `DistanceFrom` | decimal(10,2) | Tài nguyên · Cận dưới cự ly (km), lấy bằng |
| `DistanceTo` | decimal(10,2) | Tài nguyên · Cận trên cự ly (km), loại bằng |
| `UnitRate` | decimal(10,2) | Tài nguyên · Đơn giá trên kg và km |
| `TierCode` | decimal(3,0) | Chiều · Mã bậc giá |

### [VehicleOperationalStatus](../../src/cf/InformationRegisters/VehicleOperationalStatus.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `State` | EnumRef.VehicleStatus | Tài nguyên · Trạng thái vận hành |
| `Vehicle` | CatalogRef.Vehicle | Chiều · Xe được theo dõi |

### [ShipmentStatusByPoint](../../src/cf/AccumulationRegisters/ShipmentStatusByPoint.xml)

| Trường | Kiểu | Ý nghĩa |
| --- | --- | --- |
| `Quantity` | decimal(15,0) | Tài nguyên · Số đơn theo biến động, mỗi lượt một đơn vị |
| `Order` | DocumentRef.Order | Chiều · Đơn hàng |
| `RouteSegment` | CatalogRef.RouteSegment | Chiều · Chặng theo dõi |
| `Assignment` | DocumentRef.Assignment | Chiều · Phân công, có thể trống |
