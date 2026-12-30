# Lộ trình phát triển

| Mốc | Công việc | Điều kiện kết thúc | Trạng thái |
| --- | --- | --- | --- |
| M0 · Lưu cấu hình | Xuất nguyên trạng, nạp vào infobase mới, chạy CheckConfig | [Kết quả kỹ thuật](../../qa/test_results.md) và đủ tệp cấu hình | Đã kiểm tra |
| M1 · Quy trình chuẩn | Chạy TC-13 và TC-14, sau đó TC-01 đến TC-06. Đối chiếu cước, xe, vận đơn và số dư | Có bằng chứng từng bước A → B → C, kể cả thời gian chờ ở B | Đã thử BSL, còn xác minh giao diện |
| M2 · Ngoại lệ và tài chính | Chạy TC-07 đến TC-09. Xác nhận cách tính khoản phải thu | Ví dụ tính tiền được duyệt, khớp chứng từ, bản in và báo cáo | TC-07 đạt, chờ duyệt khoản thu |
| M3 · Quyền và tải | Chạy TC-10 đến TC-12 với hai phiên và các lô tăng dần | Lưu ma trận quyền, kết quả tranh chấp và số đo hiệu năng | TC-10 đạt, đã đo tải, còn chặn hai phiên |
| M4 · Bàn giao | Chạy TC-15 từ một bản clone sạch, tổng hợp lỗi và hướng dẫn | Nạp cấu hình, cập nhật database, chạy CheckConfig, dựng dữ liệu mẫu và hoàn thành [hai luồng thử nhanh](../../qa/README.md) | TC-15 đạt ở `60c277a`, chưa nghiệm thu |

Sau M4, cân nhắc quét mã khi bàn giao và cảnh báo hàng chờ lâu. Chỉ đưa vào kế hoạch triển khai sau khi thống nhất nhu cầu và ngưỡng cảnh báo. Các mốc tương lai chưa cho phép thay đổi thiết kế hiện tại.
