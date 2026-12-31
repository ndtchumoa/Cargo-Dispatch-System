# Đề cương Cargo Transportation Management System

## Bài toán

Một xe chở nhiều đơn, một đơn có thể đổi xe giữa các chặng. Nếu chỉ theo dõi trạng thái đơn tổng, người điều phối khó biết hàng đang nằm tại điểm nào và ai chịu trách nhiệm chặng tiếp theo.

Mục tiêu là truy vết được từng lần bàn giao, kiểm soát tải trọng và xác định thời điểm đủ điều kiện xuất hóa đơn. Phạm vi hiện tại dùng tuyến định sẵn. GPS, tối ưu tuyến và đối soát thu hộ nằm ngoài phạm vi kiểm chứng.

## Thiết kế và phương pháp

| Câu hỏi | Dữ liệu và quy tắc | Cách kiểm chứng |
| --- | --- | --- |
| Cước được tính thế nào? | FreightRateTable lấy mức có hiệu lực theo ngày, khoảng khối lượng và cự ly. Làm tròn tích kg × km × đơn giá đến số nguyên. | So sánh với phép tính tay tại biên giá. |
| Xe có thể nhận đơn không? | Assignment liên kết nhiều Order với một RouteSegment, xe, nhân viên và ca. | Thử đúng tải, quá tải, trùng ca và xe bận. |
| Hàng đang ở đâu? | WaybillDetail theo từng cặp đơn và chặng. ShipmentStatusByPoint phản ánh số dư. | Đối chiếu vận đơn mở với GoodsAtTransshipmentPoints. |
| Khi nào được thu tiền? | Invoice liên kết các đơn cùng người gửi đã giao đủ. | Đối chiếu InvoiceServices và RevenueByRoute. |

## Thực nghiệm và sản phẩm

Chạy [15 ca](../../qa/test_plan.md) với [dữ liệu mẫu](../guides/setup.md), lô tăng dần cho TC-12 và bản dựng sạch cho TC-15. Đếm riêng số đơn, số vận đơn và số lượt ghi sổ. Một đơn qua hai chặng có thể đóng góp hai lượt giao trong VehicleAndStaffPerformance.

Bàn giao cấu hình, biên bản kết quả và bằng chứng đã ẩn thông tin cá nhân. Điều kiện nghiệm thu đề xuất gồm không có vận đơn chờ trùng, không còn số dư của đơn đã giao xong và mỗi đơn chỉ thuộc tối đa một hóa đơn hợp lệ.

Câu hỏi cần chủ nghiệp vụ xác nhận trước khi nghiệm thu tài chính là giá trị khai báo có thuộc khoản phải thu hay chỉ dùng để định giá hàng. Hiện mã cộng khoản này với phí vận chuyển.
