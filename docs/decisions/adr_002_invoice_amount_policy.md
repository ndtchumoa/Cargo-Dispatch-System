# ADR-002 · Xác định khoản phải thu trên hóa đơn

**Trạng thái:** Pending confirmation. Chưa lựa chọn phương án thay đổi công thức.

## Bối cảnh

[InvoiceServices.GetOrdersTotal](../../src/cf/CommonModules/InvoiceServices/Ext/Module.bsl) cộng `ShippingFee` và `DeclaredValue` của các đơn. [RevenueByRoute](../../src/cf/Reports/RevenueByRoute.xml) tách tiền cước và tổng lập hóa đơn. Chủ nghiệp vụ cần xác nhận người trả và ý nghĩa khoản khai báo trước khi chốt FR-11.

## Phương án và ví dụ

Giả sử phí 25.000 VND và giá trị khai báo 2.000.000 VND. Với phương án thu hộ, giả sử riêng số tiền được ủy quyền thu là 1.500.000 VND.

| Phương án | Số tiền cần đối chiếu | Điều kiện |
| --- | --- | --- |
| A · Giữ công thức hiện tại | 2.025.000 VND trên hóa đơn | Xác nhận người gửi phải trả cả giá trị khai báo |
| B · Chỉ lập hóa đơn dịch vụ | 25.000 VND | Giá trị hàng chỉ để khai báo |
| C · Tách thu hộ | 25.000 VND tiền cước và 1.500.000 VND thu hộ theo ủy quyền | Cần quy định riêng người trả, bên nhận và cách quyết toán |

## Quyết định cần duyệt

Chủ nghiệp vụ chọn A, B hoặc C, chỉ định người chịu từng khoản, cách xử lý đơn trả và quy tắc đối với hóa đơn đã thanh toán. Ghi người duyệt, ngày hiệu lực và ví dụ tính tay được chấp thuận. Chưa có chỉ định sửa cấu hình.

## Lý do và hệ quả

Cùng giá trị khai báo có thể dẫn đến nghĩa vụ thanh toán khác nhau. Khi chốt phương án, đối chiếu BR-12, biểu mẫu, bản in, báo cáo và [TC-09](../../qa/test_plan.md). Nếu thay đổi cách tính, đánh giá tác động tới chứng từ cũ và lập kế hoạch chuyển đổi trước khi triển khai. Khớp công thức hiện tại chưa đủ để nghiệm thu chính sách.
