# Biên bản kiểm thử

## Kiểm tra kỹ thuật lần xuất đầu

Môi trường Windows, 1C:Enterprise Training 8.3.25.1560. Designer đọc bản sao riêng của infobase. Cấu hình được nạp vào một infobase trống khác.

| Bước | Kết quả | Bằng chứng quan sát |
| --- | --- | --- |
| So sánh bản sao trước khi xuất | Đạt | SHA-256 trùng với tệp gốc |
| DumpConfigToFiles theo cấu trúc phân cấp | Đạt | 124 XML, 30 BSL, 5 PNG |
| CREATEINFOBASE | Đạt | Mã thoát 0 |
| LoadConfigFromFiles và UpdateDBCfg | Đạt | Configuration successfully updated |
| CheckConfig với Server, ThinClient, ExternalConnection | Đạt | No errors found, mã thoát 0 |

Nhật ký thô được giữ ngoài Git. Kiểm tra cấu hình chưa bao gồm thao tác giao diện, quyền thực tế, in biểu mẫu hay chạy dữ liệu mô phỏng.

## Kiểm thử nghiệp vụ và khả năng tái lập

**0/15 ca đã chạy.** Toàn bộ [TC-01 đến TC-15](test_plan.md) ở trạng thái `Not Run`. Không dùng dữ liệu lịch sử để đánh dấu đạt.

Khi chạy, thêm một dòng cho mỗi lần thử và liên kết đến ảnh đã ẩn dữ liệu nhạy cảm hoặc tệp số đo.

| Ca | Ngày và commit | Nền tảng, vai trò | Dữ liệu | Kết quả thực tế | Trạng thái | Bằng chứng | Ghi chú |
| --- | --- | --- | --- | --- | --- | --- | --- |
