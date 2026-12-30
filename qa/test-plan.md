# Kịch bản kiểm thử

Dựng [dữ liệu nền](../docs/setup.md). Khôi phục trạng thái đầu cho các ca độc lập. Chạy TC-05 và TC-06 nối tiếp. Với mọi thao tác bị chặn, kiểm tra lại chứng từ và sổ sau khi tải lại màn hình.

| ID | Thao tác | Kết quả kỳ vọng |
| --- | --- | --- |
| TC-01 | Ngày D−1 nhập 99, 100, 200 kg trên tuyến 50 km | Cước lần lượt 9.900, 15.000, 40.000. |
| TC-02 | Tính lại đơn 100 kg vào D−1 và D | Cước lần lượt 15.000 và 25.000. |
| TC-03 | Ghi sổ hai lô độc lập 600 + 400 và 600 + 401 kg trên X | Lô đầu được chấp nhận. Lô sau bị từ chối, xe vẫn rảnh trong bản thử thứ hai. |
| TC-04 | Sau khi phân X cho A1, thử Y với A1 cùng ca và X với A2 khi X đang đi | Cả hai phân công xung đột đều bị chặn. |
| TC-05 | Phân X, A1 cho A → B. Nhận và giao tại B. Thử ghi lại | Chỉ một vận đơn chờ B → C, đơn tổng InTransit, báo cáo ghi nhận hàng chờ tại B. |
| TC-06 | Dùng Y, A2 đi B → C. Nhận và giao tại C | Đơn Delivered, số dư về 0, đủ điều kiện lập hóa đơn. |
| TC-07 | Trả đơn đang đi khi tắt AllowReturns, bật nhưng thiếu lý do, rồi thêm lý do | Chặn hai lần đầu. Lần cuối lưu Returned và thời gian hoàn trả. |
| TC-08 | Thử lập hóa đơn cho đơn chưa giao đủ, khác người gửi và đã có hóa đơn | Từ chối từng trường hợp, liên kết cũ giữ nguyên. |
| TC-09 | Đơn giao đủ có cước 25.000, khai báo 2.000.000. Lập hóa đơn, thanh toán, thử sửa | Theo mã hiện tại tổng là 2.025.000. Kiểm tra bản in và báo cáo, chặn sửa danh sách sau thanh toán. Ghi riêng quyết định nghiệp vụ về tổng tiền. |
| TC-10 | Đăng nhập A2 chỉ có vai trò Driver, sửa vận đơn của A1. Sau đó thử bằng A1 | A2 bị từ chối, A1 thực hiện được chuyển trạng thái hợp lệ. |
| TC-11 | Hai phiên cùng ghi sổ phân công cho X. Lặp lại với hai hóa đơn cho cùng một đơn | Mỗi cặp chỉ có một lần thành công. Kiểm tra lại trạng thái xe, hai chứng từ và liên kết đơn. |
| TC-12 | Thử 10, 100, 500 đơn khác nhau mỗi đơn 1 kg. Lặp 20 lần mỗi cỡ, đặt lại dữ liệu giữa lần chạy | Ghi số truy vấn, trung vị và p95 thời gian ghi. Chưa đặt ngưỡng đạt về tốc độ. |

Lưu mã commit, phiên bản nền tảng, vai trò, dữ liệu, kết quả thực tế và bằng chứng vào [biên bản](test-results.md). Nếu môi trường giới hạn số phiên hoặc dung lượng, đánh dấu bị chặn và ghi rõ lý do.
