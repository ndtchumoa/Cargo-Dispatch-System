# Sinh dữ liệu và đối soát báo cáo

## Cách tái lập

Dùng hai infobase tệp trống, mỗi bản cho một cỡ lô. Nạp cấu hình theo [hướng dẫn](../docs/guides/setup.md). Không dùng cơ sở đang vận hành. [DemoData](../src/cf/CommonModules/DemoData/Ext/Module.bsl) chạy ở chế độ đặc quyền. Chỉ dùng dữ liệu giả.

1. Tạo 30 khách, 16 nhân viên, 8 điểm A–H và 5 tuyến Active. Mỗi dòng dưới đây ghi chiều dài từng chặng theo km. Đây là số liệu mô phỏng độc lập theo tuyến.
2. Tạo xe V1–V4 tải 500 kg, V5–V8 tải 1.000 kg và V9–V14 tải 2.000 kg, đều Active. V15 tải 1.500 kg đang bảo trì, V16 tải 2.000 kg ngừng hoạt động. Bắt đầu với sổ vận hành trống.
3. Lập 9 bậc giá hiệu lực 01/08/2026. Ghép các khoảng kg [0, 100), [100, 500), [500, 2.000) với khoảng km [0, 100), [100, 300), [300, 1.000). Với chỉ số hàng và cột bắt đầu từ 0, giá bằng 2 cộng hai chỉ số, đơn vị VND/kg/km.
4. Thử khi tắt AllowReturns, sau đó bật trên bản thử. Gọi `DemoData.Generate(8)` từ phía máy chủ hoặc dùng `DemoData.Generate()` cho 64 đơn. Lệnh hiện tại giữ mặc định 64. Thử gọi lại cùng kỳ để kiểm tra chặn sinh trùng.
5. Chọn kỳ báo cáo bao trùm ngày 03/08–31/10/2026, gồm cả ngày cuối. Đặt ngưỡng 24 giờ. Tách ngày lập hóa đơn, ngày phân công và ngày đóng vận đơn khi đối chiếu. Không cộng số dòng bố cục thay cho số chứng từ.

| Tuyến | Hành trình | Chiều dài từng chặng | Tổng km |
| --- | --- | --- | --- |
| R001 | A → B → C | 20 + 30 | 50 |
| R002 | A → D → E | 50 + 70 | 120 |
| R003 | B → C → F | 30 + 170 | 200 |
| R004 | A → B → C → F | 50 + 100 + 200 | 350 |
| R005 | A → D → E → G → H | 100 + 120 + 180 + 200 | 600 |

## Cách sinh dữ liệu

Mỗi đơn bắt đầu lúc 06:00 một ngày riêng từ 03/08/2026. Seed 20261014 cố định. Khối lượng lấy từ 50, 100, 150, 200, 300, 400, 500, 800, 1.000, 1.200 và 1.500 kg. Giữ thứ tự danh mục theo mô tả rồi mã, xe theo mã. Tên mẫu dùng Customer1–Customer30, Staff1–Staff16. Cùng seed có thể cho kết quả khác nếu đổi thứ tự danh mục hoặc thứ tự gọi bộ sinh.

Mỗi 8 đơn có 5 đơn giao thành công, 1 hoàn trả, 1 chờ và 1 đang đi. Bộ sinh gom theo trạng thái và để chuyến đang đi cuối cùng. Xe phải hoạt động, đủ tải và có trạng thái vận hành Active hoặc chưa có bản ghi. Mỗi đơn dùng giao dịch riêng. Một lỗi chỉ hoàn tác đơn đang sinh. Nếu kỳ đã có đơn, dùng bản thử mới để tái lập cả lô.

Bộ sinh ghi chứng từ qua luồng nghiệp vụ. Khi hoàn trả, ghi ReturnTime theo thời gian mô phỏng. Khi dừng ở điểm trung chuyển, ghi lại ngày vận đơn chờ theo giờ giao chặng trước. Đơn đang đi dừng sau lần nhận hàng. Chỉ đơn giao đủ chặng mới được xét lập hóa đơn. Số đơn đã giao đủ có thể lớn hơn số hóa đơn thực lập.

## Số liệu thực nghiệm

| Chỉ tiêu | TN-01 | TN-02 |
| --- | ---: | ---: |
| Đơn tạo thành công / lỗi | 8 / 0 | 64 / 0 |
| Giao đủ / đang trên xe / chờ / trả | 5 / 1 / 1 / 1 | 40 / 8 / 8 / 8 |
| Số dư mở / xe đang bận | 2 / 1 | 16 / 8 |
| Khối lượng chờ / trên xe (kg) | 400 / 400 | 4.600 / 3.800 |
| Phiếu phân công / km kế hoạch | 18 / 1.890 | 130 / 11.220 |
| Lượt giao / lượt trả | 16 / 1 | 114 / 8 |
| Đơn trên hóa đơn | 4 | 32 |
| Cước đã lập hóa đơn (VND) | 1.772.000 | 20.556.000 |
| Giá trị khai báo (VND) | 71.400.000 | 663.950.000 |
| Đã thanh toán / còn lại (VND) | 0 / 73.172.000 | 282.381.500 / 402.124.500 |

Không có xe bảo trì, ngừng hoạt động hoặc vượt tải trong các lượt kiểm tra. Chưa chạy lô 500 hoặc 1.000 đơn. Hai cỡ lô này cần thiết kế lại cách cấp xe cho các chuyến mở. Đo thời gian ghi sổ độc lập tại [TC-12](test_results.md) thuộc một bài đo khác.

Thời gian sinh lô 8 và 64 đơn lần lượt là 1.708 và 14.331 ms, trung bình 213,5 và 223,9 ms/đơn. Tính cả giao dịch và ghi sổ, chưa đo riêng thời gian Posting. Đo trên máy có phiên thử khác, chưa đặt ngưỡng hiệu năng. Truy vấn và kết xuất báo cáo hàng mở mất 238 / 189 ms, hiệu suất 312 / 532 ms và doanh thu 159 / 232 ms. Số đo gồm thu nhật ký, mỗi cỡ một lượt cuối. Hai bản dựng liên tiếp cho kết quả trùng nhau theo từng đơn và từng dòng truy vấn ở cùng mốc chốt.

## Cách đọc ba báo cáo

- [RevenueByRoute](../src/cf/Reports/RevenueByRoute/Templates/MainDataCompositionSchema/Ext/Template.xml) lấy mỗi dòng đơn trên hóa đơn chưa đánh dấu xóa theo CreatedTime và đếm hóa đơn phân biệt. Tổng cước tách khỏi giá trị khai báo. Khoản phải thu vẫn bằng tổng hai phần theo mã hiện tại. [ADR-002](../docs/decisions/adr_002_invoice_amount_policy.md) chưa được duyệt. Khi một hóa đơn đi qua nhiều tuyến, không cộng các số đếm hóa đơn riêng của từng tuyến để suy ra tổng.
- [VehicleAndStaffPerformance](../src/cf/Reports/VehicleAndStaffPerformance/Templates/MainDataCompositionSchema/Ext/Template.xml) có hai cách xem ByVehicle và ByStaff. Mỗi phiếu ghi sổ đóng góp một chuyến và chiều dài chặng theo ngày phân công. Dòng vận đơn đóng chỉ đóng góp một lượt giao hoặc trả theo DeliveryTime hoặc ReturnTime. Hai loại dòng ghép bằng UNION ALL. Dùng tổng các cờ, không dùng số dòng. Tỷ lệ thành công bằng số lượt giao chia tổng số lượt đóng, trả 0 khi mẫu số bằng 0. Km kế hoạch không đo đường đi thực tế. Thiết lập cá nhân đã lưu Default hoặc KmDelivered cần kiểm tra lại khi chuyển sang ByVehicle và PlannedKm.
- [GoodsAtTransshipmentPoints](../src/cf/Reports/GoodsAtTransshipmentPoints/Templates/MainDataCompositionSchema/Ext/Template.xml) lấy số dư đến hết giây OnDate, bỏ trống dùng thời điểm chạy. Vận đơn chờ chưa gắn phiếu. Báo cáo tách số lượng và kg chờ khỏi số lượng và kg đang vận chuyển. Ngưỡng mặc định 24 giờ. Chỉ đơn chờ đạt ngưỡng mới tính vào BacklogFlag. Tổng giờ chờ là tổng theo đơn. Khi tái dựng lịch sử, vận đơn đã bị thay đổi sau mốc chốt có thể không giữ đủ lịch sử bàn giao.

### Chi phí xử lý

- Bộ sinh ghi một giao dịch mỗi đơn, duyệt các chặng đến điểm dừng. Tổng công việc phụ thuộc số chặng đã đi và truy vấn chọn xe ở từng lần phân công. Không suy thời gian ghi từ số đơn.
- Kiểm tra tuyến dùng tổng hợp và phép nối hai chặng kề nhau. Tra giá chỉ lấy tối đa hai dòng để phát hiện chồng lấn. Số dòng trả về không giới hạn số dòng hệ quản trị phải đọc.
- Khi ghi sổ phiếu, kiểm tra theo từng dòng có thể lặp truy vấn. [Đo TC-12](test_results.md) phân biệt lời gọi BSL và số câu SQL. Báo cáo hiệu suất ghép hai tập dữ liệu trước khi tổng hợp, còn báo cáo doanh thu phải khử trùng tham chiếu khi đếm hóa đơn.

## Kiểm tra bổ sung

| Tình huống | Kết quả quan sát |
| --- | --- |
| Mười đơn 100 kg trên cùng hóa đơn, hai chặng 20 và 30 km | Một hóa đơn, 250.000 VND cước. Hai phiếu, 20 lượt giao, tổng 50 km kế hoạch. |
| Hai phiếu, mỗi phiếu 9 giao và 1 trả | Bảng theo xe hiển thị 90% thành công. Kỳ trống kết xuất được. |
| Nhận ngày 31/08, trả 01/09 | Hai lượt trả ghi vào tháng 9. |
| Tài khoản Driver | Không có quyền Use trên cả ba báo cáo. Chưa chạy toàn bộ ma trận phân quyền. |

[Đối chiếu hóa đơn, số chuyến và chuyển tháng](evidence/v0_9_0/reports/report_checks.txt) · [Lô 8](evidence/v0_9_0/reports/demo_08.txt) · [Lô 64](evidence/v0_9_0/reports/demo_64.txt)

Hai bài thử nhiều đơn chung phiếu và chuyển tháng dùng bản ngay trước khi sửa mốc số dư. Hai báo cáo doanh thu và hiệu suất giữ nguyên giữa hai lượt. Các nhật ký gồm số liệu tổng hợp kiểm tra lại theo mã đơn và trích đoạn từ 1C. Dòng dataset là kết quả truy vấn, render là dữ liệu đọc từ ô bảng DCS. Số dòng bố cục chỉ xác nhận báo cáo kết xuất được. Chưa kiểm tra trực quan màu cảnh báo và biểu đồ.
