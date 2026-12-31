# Kiến trúc Cargo Transportation Management System

Ứng dụng dùng một cấu hình 1C với năm phân hệ giao diện. Các biểu mẫu nhận thao tác, mô-đun dùng chung xử lý quy tắc, mô-đun chứng từ kiểm tra lúc ghi và cập nhật sổ. [Từ điển dữ liệu](data_dictionary.md) mô tả các trường liên kết.

```mermaid
flowchart TD
    O[Order] --> F[FreightRates]
    F --> T[(FreightRateTable)]
    A[Assignment] --> D[DispatchRules]
    D --> V[(VehicleOperationalStatus)]
    A -->|Nhận hoặc giao hàng| S[TrackingServices]
    S --> W[WaybillDetail]
    W -->|Posting| P[(ShipmentStatusByPoint)]
    W -->|OnWrite| C[WaybillCascade]
    C -->|Tạo vận đơn chờ| W
    C -->|Cập nhật trạng thái| O
    I[Invoice] -->|Liên kết đơn đã giao| O
    I --> B[InvoiceServices]
```

## Một lần bàn giao tại B

1. Trên tuyến A → B → C, [TrackingServices](../../src/cf/CommonModules/TrackingServices/Ext/Module.bsl) kiểm tra nhân viên, phân công đã ghi sổ và đơn thuộc phân công.
2. [WaybillDetail](../../src/cf/Documents/WaybillDetail/Ext/ObjectModule.bsl) kiểm tra thời điểm giao, ghi biến động đóng chặng A → B.
3. [WaybillDetailOnWrite](../../src/cf/EventSubscriptions/WaybillDetailOnWrite.xml) gọi [WaybillCascade](../../src/cf/CommonModules/WaybillCascade/Ext/Module.bsl) trong giao dịch ghi. Nếu chưa có vận đơn B → C, hệ thống tạo bản chờ. Trạng thái chờ không kích hoạt tạo thêm chặng. Ngoại lệ phát sinh trong giao dịch sẽ làm thao tác ghi thất bại.
4. Đơn tổng vẫn đang vận chuyển. Khi giao tại C, OrderRules kiểm tra đủ chặng trước khi chuyển sang Delivered. Việc giải phóng xe phụ thuộc các đơn cùng phân công.

## Đối chiếu báo cáo

| Báo cáo | Đơn vị quan sát | Lưu ý |
| --- | --- | --- |
| [GoodsAtTransshipmentPoints](../../src/cf/Reports/GoodsAtTransshipmentPoints.xml) | Vị trí đơn theo chặng | Phân công rỗng biểu thị hàng chờ. |
| [VehicleAndStaffPerformance](../../src/cf/Reports/VehicleAndStaffPerformance.xml) | Chuyến và lượt theo xe hoặc nhân viên | Một phiếu tính một chuyến. Mỗi vận đơn đóng tính một lượt [theo cách đối soát](../../qa/demo_experiments.md). |
| [RevenueByRoute](../../src/cf/Reports/RevenueByRoute.xml) | Đơn trên hóa đơn theo tuyến | Tách phí vận chuyển khỏi tổng lập hóa đơn. |

Xem [ma trận quyền](permissions.md) để phân biệt quyền trực tiếp với lệnh xử lý qua mô-đun. Xem [hướng dẫn dựng bản thử](../guides/setup.md) trước khi tái hiện luồng.
