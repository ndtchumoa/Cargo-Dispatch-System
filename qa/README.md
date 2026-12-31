# Kiểm thử Cargo Transportation Management System

[Bảng kiểm thử theo tình huống](test_cases.md) gồm ca hợp lệ, không hợp lệ, giá trị biên và ngoại lệ của 15 nhóm kiểm thử.

[Thiết lập dữ liệu](../docs/guides/setup.md) · [Kịch bản](test_plan.md) · [Kết quả](test_results.md) · [Thực nghiệm và báo cáo](demo_experiments.md) · [Tiêu chí chất lượng](../rules.md#qa)

## Ghi nhận một ca

- **Thiết kế** trong `test_plan.md` gồm mã, tiêu đề, mục tiêu, liên kết quy tắc và ca sử dụng, ưu tiên, loại, điều kiện đầu, dữ liệu, bước thực hiện, kết quả mong đợi và trạng thái dữ liệu sau thử.
- **Thực thi** trong `test_results.md` gồm kết quả thực tế, trạng thái, bằng chứng và ghi chú. Ghi ngày, commit, nền tảng và vai trò để tái lập.
- **Ưu tiên** theo Critical, High, Medium, Low. Phân biệt mức ưu tiên chạy ca với mức nghiêm trọng của lỗi.
- **Truy vết** từ yêu cầu đến ca sử dụng, quy tắc và kiểm thử. Tra [ma trận truy vết](traceability_matrix.md) theo mã yêu cầu. Ví dụ hiện có là `UC-02 → BR-04 → TC-03`. Chỉ dùng mã yêu cầu thực tế.

| Trạng thái | Khi sử dụng |
| --- | --- |
| Passed | Đã chạy và đúng kết quả mong đợi |
| Failed | Đã chạy và có sai lệch |
| Blocked | Có trở ngại cụ thể, ghi nguyên nhân |
| Not Run | Chưa thực hiện |
| Skipped | Chủ động bỏ qua, ghi lý do |
| Not Applicable | Ngoài phạm vi áp dụng |

Tỷ lệ đạt bằng số Passed chia tổng Passed và Failed. Nếu mẫu số bằng 0, ghi chưa có số liệu. Tỷ lệ bao phủ yêu cầu tính theo số yêu cầu riêng biệt có ca đã chạy chia số yêu cầu trong phạm vi. Khi chưa xác định danh sách yêu cầu, không suy từ số ca.

## Bằng chứng và lỗi

Ví dụ đường dẫn từ gốc kho là `qa/evidence/v0_9_0/tc_03/tc_03_capacity_exceeded.png`. Có thể dùng ảnh, video, log đã lọc, truy vấn đối soát, báo cáo tự động, bảng đối chiếu mong đợi và thực tế, bản in hoặc báo cáo xuất. Chỉ đính kèm bằng chứng thật đã xử lý dữ liệu nhạy cảm.

Theo dõi lỗi trên GitHub Issues. Dùng mức Blocker khi không thể tiếp tục, Critical cho mất dữ liệu, sai tiền hoặc sai quyền, Major cho lỗi luồng chính, Minor cho chức năng phụ và Trivial cho lỗi trình bày. Luồng chuẩn là Open → In Progress → Resolved → Verified → Closed. Dùng Reopened, Duplicate, Rejected hoặc Deferred khi phù hợp, ghi rõ lý do.

## Hai luồng thử nhanh

Sau khi dựng từ bản clone sạch, khởi động ứng dụng, đăng nhập theo vai trò, tạo danh mục và đối chiếu quyền.

1. **Giao thành công.** Tạo đơn, tính cước, ghi sổ phân công, nhận hàng, giao qua B và kết thúc tại C. Kiểm tra hóa đơn, thanh toán, tạo báo cáo và xem bản in.
2. **Hoàn trả.** Dùng đơn riêng đã nhận hàng, nhập lý do, xác nhận trả. Đối chiếu trạng thái, số dư và việc ngăn lập hóa đơn.

Đây là hướng dẫn thực thi. Khi có kết quả và quyết định nghiệm thu, tổng hợp trong [biên bản nghiệm thu](acceptance_report.md).
