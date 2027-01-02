# Ma trận truy vết yêu cầu

Đọc từ trái sang phải để đi từ [yêu cầu](../docs/project/requirements.md) đến [ca sử dụng](../docs/business/use_cases.md), [quy tắc](../docs/business/business_rules.md) và [kịch bản](test_plan.md). Dấu gạch dài biểu thị chưa gán mã tương ứng. Liên kết tới một ca chỉ phản ánh phạm vi thiết kế, có thể mới kiểm tra một phần.

| Yêu cầu | Ca sử dụng | Quy tắc | Kiểm thử | Điểm cần lưu ý |
| --- | --- | --- | --- | --- |
| FR-01 | UC-01 | BR-01 | TC-13 | [Đầu vào đơn](test_plan.md#tc-13), phân biệt chặn tại trường và khi lưu. |
| FR-02 | UC-01 | BR-02 | TC-14 | [Tuyến và chặng](test_plan.md#tc-14), ghi lại bước từ chối. |
| FR-03 | UC-01 | BR-03 | TC-01, TC-02 | [TC-01.B–D và TC-02.B kiểm tra thiếu giá và chồng bậc.](test_cases.md) |
| FR-04 | UC-02 | BR-04, BR-05 | TC-03, TC-04, TC-11 | [TC-03.D kiểm tra dòng trùng, TC-03.F giữ tải, TC-04.E đối chiếu trạng thái xe, TC-11.B kiểm tra trùng ca đồng thời.](test_cases.md) |
| FR-05 | UC-03, UC-04 | BR-06, BR-07, BR-08 | TC-05, TC-06, TC-10 | [TC-06.C kiểm tra nhận chặng sau quá sớm.](test_cases.md) |
| FR-06 | UC-03 | BR-08, BR-09 | TC-05, TC-11.D | Kiểm tra cả khi lặp thao tác. |
| FR-07 | UC-04 | BR-09 | TC-06, TC-04.F | Chạy sau TC-05. |
| FR-08 | UC-05 | BR-10 | TC-07 | Kiểm tra sự kiện hoàn trả. |
| FR-09 | UC-06 | BR-11 | TC-08, TC-11 | [TC-08.C kiểm tra dòng trùng trong cùng hóa đơn.](test_cases.md) |
| FR-10 | UC-06 | BR-12 | TC-09 | Kiểm tra tính bất biến độc lập với công thức tiền. |
| FR-11 | UC-06, UC-07 | BR-12 | TC-09 | Chờ quyết định theo ADR-002. |
| FR-12 | UC-07 | BR-09, BR-12 | TC-05, TC-06, TC-09 | [TC-09.B đối chiếu lượt giao và số đơn tính tiền.](test_cases.md) |
| NFR-01 | UC-03 | BR-07 | TC-10 | [TC-10.B kiểm tra tài khoản chưa gắn nhân viên.](test_cases.md) |
| NFR-02 | UC-02, UC-06 | BR-05, BR-11 | TC-11 | [Blocked trên Training](test_results.md). Cần hai phiên độc lập trên cùng infobase. |
| NFR-03 | UC-02 | BR-04 | TC-12 | Đã đo 60 mẫu TC-12.A. Đo lại cùng điều kiện trước khi so sánh tốc độ. |
| NFR-04 | UC-01, UC-02, UC-03, UC-04, UC-05, UC-06, UC-07 | — | TC-15 | [Tái lập từ Git](test_plan.md#tc-15) và hai luồng thử nhanh. Không có BR riêng cho quy trình dựng môi trường. |

## Cách sử dụng

- Trước khi thay đổi, tìm các dòng chứa quy tắc liên quan và lấy hợp các mã TC để chọn ca hồi quy. Ví dụ thay đổi BR-12 cần xem FR-10, FR-11 và FR-12.
- Với TC-13 và TC-14, đối chiếu từng biến thể trong [biên bản](test_results.md). Với TC-15, lưu kết quả dựng mới và [hai luồng thử nhanh](README.md) cùng mã commit.
- Có 16/16 yêu cầu đề xuất liên kết ít nhất một mã TC. Đây là số liên kết thiết kế theo yêu cầu. Ở v0.9.3, 12 FR và NFR-01, NFR-03, NFR-04 có ít nhất một ca đã chạy, đạt 15/16 (93,75%). NFR-02 còn bị chặn. Xem [giới hạn và ngoại lệ](acceptance_report.md).

## Truy vết 18 ca bổ sung

Mã yêu cầu và quy tắc là điểm đối chiếu gần nhất. Các ca mở rộng không tự bổ sung nghĩa vụ vào yêu cầu đã duyệt. Mức ưu tiên dưới đây áp dụng riêng cho biến thể mới.

| Mốc đầu tiên | Biến thể | Ưu tiên | Yêu cầu liên quan | Ca sử dụng và quy tắc | Phạm vi cần chứng minh |
| --- | --- | --- | --- | --- | --- |
| v0.9.3 | TC-03.G–H | Critical | FR-02, FR-04 | UC-01, UC-02, BR-02, BR-04 | Đổi tuyến trên đơn và sửa danh mục khi phiếu mở |
| v0.9.3 | TC-04.F–G | Critical | FR-04, FR-07 | UC-02, UC-04, BR-05, BR-09 | Giữ xe còn việc, bảo toàn bảo trì khi hủy |
| v0.9.3 | TC-04.H–I | High | FR-04 | UC-02, BR-05 | Tài nguyên đánh dấu xóa |
| v0.9.3 | TC-11.D | Critical | FR-06, NFR-02 | UC-03, BR-08, BR-09 | Nhận hàng đồng thời chỉ có một hiệu lực |
| v0.9.3 | TC-11.E–F | Critical | FR-04, NFR-02 | UC-02, BR-04, BR-05 | Không chặn nhầm khác ca, không ghi quá tải |
| v0.9.3 | TC-16.A | Critical | Bổ trợ NFR-04 | — | Phục hồi có dữ liệu, độc lập với dựng mới TC-15 |
| v0.10.0 | TC-08.D, TC-09.D | Critical | FR-09 đến FR-12 | UC-06, UC-07, BR-11, BR-12 | Bất biến số tiền, chính sách và báo cáo |
| v0.10.0 | TC-10.C–D | Critical | Mở rộng NFR-01 | UC-03, BR-07 | Quyền đơn và kết hợp, tách khỏi phạm vi riêng của Driver |
| v0.10.1 | TC-12.B–C | High | NFR-02, NFR-03 | UC-02, BR-04, BR-05 | Chi phí ghi và chờ khóa |
| v1.0.0-rc.1 | TC-16.B–C | Critical | Bổ trợ NFR-04 | — | Nâng cấp và quay lui |

Đối chiếu [bước thử](test_cases.md) với [kết quả thực tế](test_results.md) theo đúng mã và commit. Không cộng thêm yêu cầu chỉ vì có nhiều biến thể.
