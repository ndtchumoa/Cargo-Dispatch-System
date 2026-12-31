# Ma trận truy vết yêu cầu

Đọc từ trái sang phải để đi từ [yêu cầu](../docs/project/requirements.md) đến [ca sử dụng](../docs/business/use_cases.md), [quy tắc](../docs/business/business_rules.md) và [kịch bản](test_plan.md). Dấu gạch dài biểu thị chưa gán mã tương ứng. Liên kết tới một ca chỉ phản ánh phạm vi thiết kế, có thể mới kiểm tra một phần.

| Yêu cầu | Ca sử dụng | Quy tắc | Kiểm thử | Điểm cần lưu ý |
| --- | --- | --- | --- | --- |
| FR-01 | UC-01 | BR-01 | TC-13 | [Đầu vào đơn](test_plan.md#tc-13), phân biệt chặn tại trường và khi lưu. |
| FR-02 | UC-01 | BR-02 | TC-14 | [Tuyến và chặng](test_plan.md#tc-14), ghi lại bước từ chối. |
| FR-03 | UC-01 | BR-03 | TC-01, TC-02 | [TC-01.B–D và TC-02.B kiểm tra thiếu giá và chồng bậc.](test_cases.md) |
| FR-04 | UC-02 | BR-04, BR-05 | TC-03, TC-04, TC-11 | [TC-03.D kiểm tra dòng trùng, TC-03.F giữ tải, TC-04.E đối chiếu trạng thái xe, TC-11.B kiểm tra trùng ca đồng thời.](test_cases.md) |
| FR-05 | UC-03, UC-04 | BR-06, BR-07, BR-08 | TC-05, TC-06, TC-10 | [TC-06.C kiểm tra nhận chặng sau quá sớm.](test_cases.md) |
| FR-06 | UC-03 | BR-08, BR-09 | TC-05 | Kiểm tra cả khi lặp thao tác. |
| FR-07 | UC-04 | BR-09 | TC-06 | Chạy sau TC-05. |
| FR-08 | UC-05 | BR-10 | TC-07 | Kiểm tra sự kiện hoàn trả. |
| FR-09 | UC-06 | BR-11 | TC-08, TC-11 | [TC-08.C kiểm tra dòng trùng trong cùng hóa đơn.](test_cases.md) |
| FR-10 | UC-06 | BR-12 | TC-09 | Kiểm tra tính bất biến độc lập với công thức tiền. |
| FR-11 | UC-06, UC-07 | BR-12 | TC-09 | Chờ quyết định theo ADR-002. |
| FR-12 | UC-07 | BR-09, BR-12 | TC-05, TC-06, TC-09 | [TC-09.B đối chiếu lượt giao và số đơn tính tiền.](test_cases.md) |
| NFR-01 | UC-03 | BR-07 | TC-10 | [TC-10.B kiểm tra tài khoản chưa gắn nhân viên.](test_cases.md) |
| NFR-02 | UC-02, UC-06 | BR-05, BR-11 | TC-11 | [Blocked trên Training](test_results.md). Cần hai phiên độc lập trên cùng infobase. |
| NFR-03 | UC-02 | BR-04 | TC-12 | Chưa có mốc đo ban đầu. |
| NFR-04 | UC-01, UC-02, UC-03, UC-04, UC-05, UC-06, UC-07 | — | TC-15 | [Tái lập từ Git](test_plan.md#tc-15) và hai luồng thử nhanh. Không có BR riêng cho quy trình dựng môi trường. |

## Cách sử dụng

- Trước khi thay đổi, tìm các dòng chứa quy tắc liên quan và lấy hợp các mã TC để chọn ca hồi quy. Ví dụ thay đổi BR-12 cần xem FR-10, FR-11 và FR-12.
- Với TC-13 và TC-14, đối chiếu từng biến thể trong [biên bản](test_results.md). Với TC-15, lưu kết quả dựng mới và [hai luồng thử nhanh](README.md) cùng mã commit.
- Có 16/16 yêu cầu đề xuất liên kết ít nhất một mã TC. Đây là số liên kết thiết kế theo yêu cầu. Chỉ tính tỷ lệ bao phủ thực thi khi chốt phạm vi và có kết quả theo [quy tắc QA](README.md).
