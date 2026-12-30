# Hướng dẫn làm việc trong kho mã

Đọc [RULES.md](RULES.md) và [đề cương](docs/proposal.md) trước khi sửa. Hướng dẫn áp dụng cho toàn bộ kho.

1. Kiểm tra `git status --short`. Giữ nguyên công việc đang có của người dùng.
2. Với yêu cầu tài liệu, chỉ sửa Markdown. Không chạy lệnh ghi vào infobase gốc. Xác nhận `git diff HEAD -- src/cf` rỗng nếu ban đầu thư mục sạch.
3. Chỉ sửa cấu hình khi chủ dự án yêu cầu rõ. Làm việc trên nhánh riêng và infobase thử theo [setup](docs/setup.md). Không dùng đường dẫn tự suy đoán cho thao tác nạp hay cập nhật.
4. Tra quy tắc cước trong FreightRates, phân công trong DispatchRules, vòng đời đơn trong OrderRules và WaybillCascade, tổng tiền trong InvoiceServices. Kiểm tra cả mô-đun đối tượng và biểu mẫu liên quan.
5. Khi báo cáo, nêu tệp thay đổi, kiểm tra đã chạy, kết quả và phần chưa kiểm chứng. Chỉ đánh dấu đạt khi có bằng chứng. Không đưa thông tin tài khoản, nhật ký thô hay dữ liệu khách hàng vào commit.
