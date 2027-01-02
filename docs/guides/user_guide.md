# Hướng dẫn sử dụng theo vai trò

Dùng [bộ dữ liệu thử](setup.md) với hai khách hàng S và R, tuyến A → B → C và hai xe X, Y. Hướng dẫn dựa trên mã biểu mẫu của cấu hình gốc. Tên lệnh tiếng Anh được giữ để tra cứu. Chưa xác nhận vị trí nút bằng thao tác trực tiếp.

## Tiếp nhận đơn

1. Nhân viên tiếp nhận mở `Order`, tạo đơn ngày D. Chọn S ở `Sender`, R ở `Recipient` và tuyến đã thiết lập.
2. Nhập 100 kg và giá trị khai báo 2.000.000 VND. Với bảng giá mẫu, kiểm tra cước 25.000 VND trước khi lưu.
3. Ghi lại số đơn. Nếu không có giá, kiểm tra ngày hiệu lực, khoảng kg và tổng km. Đừng tự cộng giá trị khai báo vào trường cước.

## Điều phối và bàn giao

| Người thực hiện | Thao tác | Dấu hiệu cần kiểm tra |
| --- | --- | --- |
| Điều phối viên | Tạo `Assignment` cho A → B, chọn X, A1 và ca. Thêm đơn vào bảng `Orders` rồi ghi sổ. | Phân công đã ghi sổ. Dùng **Print dispatch order** khi cần lệnh điều xe. |
| A1 | Mở phân công, chọn dòng đơn rồi nhấn **Confirm pickups** khi nhận hàng. | Có vận đơn A → B đang vận chuyển. |
| A1 | Tại B, chọn lại dòng và nhấn **Mark delivered**. | Chặng đầu đã giao, chặng sau đang chờ. Đơn tổng vẫn đang vận chuyển. |
| Điều phối viên | Lập và ghi sổ phân công B → C cho Y và A2. | Đơn thuộc đúng chặng kế tiếp. |
| A2 | Chọn dòng, xác nhận nhận hàng rồi xác nhận giao khi tới C. | Đơn tổng đã giao. Không còn số dư hàng chờ của đơn. |

**Nếu chọn nhiều đơn**, [biểu mẫu phân công](../../src/cf/Documents/Assignment/Forms/DocumentForm/Ext/Form/Module.bsl) xử lý từng dòng độc lập. Khi có thông báo lỗi, tải lại danh sách và đối chiếu từng số đơn trước khi thử lại. Không mặc định mọi dòng đều thất bại.

## Hoàn trả

Trên đơn đang vận chuyển, chọn dòng thuộc phân công của mình, dùng **Report return** và nhập lý do. Kiểm tra `Returned` cùng thời điểm trả. Nếu chức năng bị tắt, liên hệ người phụ trách cấu hình. Không đưa đơn đã trả vào hóa đơn giao thành công.

## Lập hóa đơn và đối chiếu

Kế toán tạo `Invoice` cho S, thêm đơn đã giao đủ và lưu ở trạng thái `Unpaid`. Kiểm tra **Total amount** theo [chính sách đang chờ xác nhận](../decisions/adr_002_invoice_amount_policy.md). Trong bản thử, dùng **Register payment** để mô phỏng thanh toán, kiểm tra `Paid` và thời điểm hoàn tất. Lưu trước khi dùng **Print shipping invoice**.

Giám đốc đối chiếu [ba báo cáo](../technical/architecture.md) theo cùng kỳ. Chọn đúng đơn để phân biệt hai lượt giao chặng với một đơn tính tiền.

## Khi thao tác bị chặn

- Chưa ghi sổ hoặc chưa chọn dòng thì kiểm tra trạng thái phân công và vùng chọn.
- Tài xế không thấy phân công thì đối chiếu tài khoản, `DeliveryStaff.UserName` và [quyền đọc](../technical/permissions.md).
- Khi báo quá tải, tách lô hoặc đổi xe, sau đó kiểm tra lại tổng kg và ca.
- Nếu cần đổi tuyến hoặc khối lượng đơn đang chờ, nhờ điều phối viên hủy ghi sổ phiếu đang mở khi chưa có vận đơn liên kết. Kiểm tra lại chặng, cước và tổng tải trước khi ghi sổ lại. Muốn sửa chặng trong danh mục, kiểm tra cả các phiếu khác đang dùng tuyến.
- Nếu xe chưa được trả sau khi giao hàng, đối chiếu từng đơn trên phiếu, kể cả đơn chưa nhận. Chỉ trả xe khi tất cả các đơn đã giao xong chặng hoặc đã hoàn trả. Khi xe đang bảo trì, hủy ghi sổ không đưa xe về trạng thái sẵn sàng.
- Nếu xe bị từ chối, đối chiếu trạng thái danh mục với sổ vận hành. Chọn xe khác khi xe đang đi, bảo trì, ngừng hoạt động hoặc bản ghi thiếu trạng thái.
