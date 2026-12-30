# Quy tắc quản lý thay đổi

## Cấu hình

- Bản xuất đầu tiên trong `src/cf` là mốc đối chiếu thiết kế. Giữ nguyên UUID, tên metadata, biểu mẫu, quyền, mã hóa và dấu xuống dòng.
- Chọn một nơi chỉnh sửa mỗi lần. Sau khi chỉnh metadata bằng Designer, xuất sang thư mục tạm và xem diff trước khi cập nhật Git. Khi chỉnh BSL bằng trình soạn thảo, nạp vào infobase thử trước khi xuất lại.
- Tách thay đổi tài liệu, mã nghiệp vụ và dữ liệu mẫu thành commit riêng. Dùng nhánh như `docs/test-plan` hoặc `fix/dispatch-capacity`. Ghi lý do, phạm vi và ca kiểm thử trong pull request.

## Điều kiện bảo toàn nghiệp vụ

- Giao xong chặng trung gian phải giữ đơn đang vận chuyển. Mỗi cặp đơn và chặng chỉ có một vận đơn hợp lệ.
- Khi từ chối ghi sổ, đối chiếu lại trạng thái xe, liên kết chứng từ và số dư.
- Thay đổi công thức tiền cần có ví dụ tính tay được chủ nghiệp vụ xác nhận và đối chiếu với báo cáo, hóa đơn, bản in.
- Không đưa infobase, tệp sao lưu, thông tin đăng nhập hay dữ liệu nhận diện khách hàng vào Git. Dùng dữ liệu giả cho ảnh minh chứng.

## Trước khi hợp nhất

Kiểm tra danh sách tệp staged bằng `git diff --cached --name-status`. Với thay đổi cấu hình, nạp thử, chạy CheckConfig và các ca liên quan trong [kế hoạch](qa/test-plan.md). Ghi kết quả theo [mẫu](qa/test-results.md).
