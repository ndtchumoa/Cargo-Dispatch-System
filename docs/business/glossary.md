# Thuật ngữ vận tải và 1C

Dùng ví dụ một đơn đi A → B → C, xe X chạy chặng đầu và xe Y chạy chặng sau. Các tên trong cột giữa giúp tra cứu [từ điển dữ liệu](../technical/data_dictionary.md).

| Thuật ngữ | Định danh hoặc tên tiếng Anh | Cách hiểu trong dự án |
| --- | --- | --- |
| Tuyến | `Route` | Hành trình đầy đủ A → C. |
| Chặng | `RouteSegment` | Một phần có thứ tự của tuyến, ví dụ B → C. |
| Điểm trung chuyển | `TransshipmentPoint` | Nơi bàn giao hàng. Điểm B vừa là đích chặng đầu vừa là nơi đi chặng sau. |
| Đơn hàng | `Order` | Yêu cầu vận chuyển xuyên suốt, vẫn là một đơn khi đổi xe. |
| Phân công | `Assignment` | Xe, nhân viên, ca và danh sách đơn của một chặng. |
| Vận đơn chi tiết | `WaybillDetail` | Kết quả di chuyển của một đơn trên một chặng. |
| Ghi sổ | Posting | Xử lý chứng từ để cập nhật trạng thái hoặc biến động sổ. Lưu nháp chưa xác nhận vận chuyển. |
| Sổ thông tin | Information register | Ghi giá theo ngày hoặc trạng thái vận hành theo xe. |
| Sổ tích lũy | Accumulation register | Ghi biến động để tính số dư hàng theo đơn, chặng và phân công. |
| Hàng chờ | `PendingProcessing` | Vận đơn ở B chưa nhận lên Y. Đơn tổng có thể vẫn là `InTransit`. |
| Đã giao | `Delivered` | Trên vận đơn là xong một chặng. Trên đơn hàng là xong toàn tuyến. |
| Hoàn trả | `Returned` | Kết thúc luồng giao do hàng bị trả, có thời điểm và lý do. |
| Cước | `ShippingFee` | Phí theo khối lượng, quãng đường và đơn giá hiệu lực. |
| Giá trị khai báo | `DeclaredValue` | Giá trị hàng do người gửi khai. Cần xác nhận cách dùng trong hóa đơn. |
| Thu hộ | Cash on delivery (COD) | Thu tiền thay bên bán. Chưa có quy trình đối soát COD trong phạm vi này. |
| Hóa đơn | `Invoice` | Tập hợp đơn đủ điều kiện của một người gửi. `Paid` là trạng thái thanh toán. |

## Ví dụ đối chiếu

Sau khi giao tại B, vận đơn A → B đã giao, vận đơn B → C đang chờ và đơn tổng đang vận chuyển. Khi giao tại C, báo cáo hiệu suất có thể ghi hai lượt giao. Kế toán vẫn chỉ tính đơn một lần. Xem [hướng dẫn người dùng](../guides/user_guide.md).
