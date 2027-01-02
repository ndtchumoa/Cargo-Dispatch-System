# TC-15.A · Tái lập từ clone sạch

Ngày 2027-01-03 (UTC+7), Windows, 1C:Enterprise Training 8.3.25.1560, chế độ tệp. Thực hiện [sáu bước](../../../test_plan.md#tc-15) trên dữ liệu giả ngoài kho. Kết quả `Passed` ở lớp dịch vụ và đối tượng.

## Dựng nguyên cấu hình

Clone cục bộ bằng `git clone --no-local --no-checkout`, checkout tách rời. HEAD trước và sau đều là `39392dd605d91555534a8f0a1c6b0c1995606b6c`. Hai lần `git status --porcelain` đều rỗng. Không đổi file trong clone.

| Bước trên infobase trống | Mã thoát | Trích log đã lọc |
| --- | --- | --- |
| CREATEINFOBASE | 0 | Creation of infobase (…) completed successfully |
| /LoadConfigFromFiles và /UpdateDBCfg | 0 | Configuration successfully updated |
| /CheckConfig -Server -ThinClient -ExternalConnection | 0 | No errors found |

## Đăng nhập và đối soát nghiệp vụ

Bản sao riêng của cấu hình có mã thử tạm, không chèn bộ đếm vào DispatchRules. Lượt đầu chưa đăng nhập theo vai trò, mã thử gặp lỗi khi đọc Comment của vận đơn chưa tìm thấy. Bỏ kết quả lượt đó. Trên infobase mới, dùng qa_disp (SystemAdministrator và Dispatcher) cho hai luồng. Gắn A1 và A2 với qa_a1 và qa_a2. Tài khoản đơn vai trò dùng ThinClient sau khi trình khởi chạy ban đầu báo hộp thoại bị vô hiệu hóa. Log xác nhận mở phiên, chưa kiểm tra từng thao tác qua giao diện.

Các phiên lần lượt là hai Driver, OrderIntakeClerk, Accountant, Director và SystemAdministrator.

```text
BEGIN THIN qa_a1
END THIN
BEGIN THIN qa_a2
END THIN
BEGIN THIN qa_clerk
END THIN
BEGIN THIN qa_acc
END THIN
BEGIN THIN qa_dir
END THIN
BEGIN THIN qa_admin
END THIN
```

Hai đơn 100 kg, khai báo 0 VND, ngày 2026-10-12, cước mỗi đơn 25.000 VND. GoodsAtTransshipmentPoints ghi một đơn chờ tại B giữa hai chặng. VehicleAndStaffPerformance ghi hai lượt giao và một lượt trả. RevenueByRoute và nội dung bản in cùng ghi 25.000 VND đã thanh toán. Không đánh giá bố cục bản in. Cả hai xe trở lại Active.

```text
BEGIN SMOKE qa_disp
B waiting=1 flag=1 pointB=Yes
delivery=Delivered balance=0 invoice=Paid total=25,000
PRINT SHIPPING INVOICE|INVOICE DOCUMENT|Invoice Number:|000000001|Created time:|1/3/2027 2:18:56 AM|Status:|Paid|Customer name:|S-6-c517|Phone:|Address:|No.|Order number|Order date|Route|Weight (kg)|Shipping fee|Declared value|Line total|1|00000000001|10/12/2026 6:00:00 AM|Route-5-12f8|100|25,000|0|25,000|Total shipping fee:|25,000|Total declared value:|0|Total amount:|25,000|Payment information:|PAID on 1/3/2027 2:18:56 AM|
service errors=
return=Returned balance=0 reason=Refused
invoice attempt=Row 1: the order is not fully delivered. / Failed to save: "Invoice"!
ORDER|00000000001|Delivered|25,000|0|000000001
ORDER|00000000002|Returned|25,000|0|
ASSIGN|000000001|Yes|V943778F4FD|Leg1
ASSIGN|000000002|Yes|V01364584DA|Leg2
ASSIGN|000000003|Yes|V943778F4FD|Leg1
WAYBILL|000000001|00000000001|000000001|Delivered|1/3/2027 2:18:55 AM|1/3/2027 2:18:55 AM|1/1/0001 12:00:00 AM
WAYBILL|000000002|00000000001|000000002|Delivered|1/3/2027 2:18:56 AM|1/3/2027 2:18:56 AM|1/1/0001 12:00:00 AM
WAYBILL|000000003|00000000002|000000003|Returned|1/3/2027 2:18:56 AM|1/1/0001 12:00:00 AM|1/3/2027 2:18:56 AM
INVOICE|000000001|Paid|1/3/2027 2:18:56 AM|1/3/2027 2:18:56 AM
VEHICLE|V01364584DA|Active
VEHICLE|V943778F4FD|Active
performance height=73
delivered=2 returned=1
revenue height=71
fee=25,000 invoiced=25,000 paid=25,000
END SMOKE
```
