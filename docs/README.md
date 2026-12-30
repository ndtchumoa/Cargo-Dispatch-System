# Tài liệu Cargo Dispatch System

Bắt đầu với [đề cương](project/proposal.md) để hiểu bài toán hoặc [hướng dẫn dựng môi trường](guides/setup.md) để chạy trên bản thử. [Quy chuẩn phát triển](../rules.md) và [hướng dẫn AI](../AGENTS.md) áp dụng cho toàn kho.

## Tra cứu theo công việc

| Câu hỏi | Tài liệu chính |
| --- | --- |
| Dự án giải quyết vấn đề gì, đã đến giai đoạn nào? | [Đề cương](project/proposal.md) · [Lộ trình](project/roadmap.md) |
| Ai làm gì khi đơn đi qua nhiều chặng? | [Ca sử dụng](business/use_cases.md) · [Quy tắc nghiệp vụ](business/business_rules.md) |
| Đơn được ghi vào đâu, ai được sửa? | [Kiến trúc](technical/architecture.md) · [Từ điển dữ liệu](technical/data_dictionary.md) · [Phân quyền](technical/permissions.md) |
| Làm sao kiểm tra lại? | [Dựng môi trường](guides/setup.md) · [Kiểm thử](../qa/README.md) · [Lịch sử thay đổi](../changelog.md) |

## Tài liệu cần bổ sung khi có đủ thông tin

- `project/requirements.md` quản lý yêu cầu chức năng và phi chức năng. `business/glossary.md` giải thích thuật ngữ dùng chung.
- `technical/developer_guide.md` mô tả quy trình phát triển. Trong `guides/`, bổ sung `user_guide.md`, `deployment.md` và `backup_recovery.md` sau khi xác minh các bước tương ứng.
- `project/known_issues.md` chỉ tổng hợp ảnh hưởng và dẫn đến GitHub Issues. Thông tin truy vết và nghiệm thu thuộc [QA](../qa/README.md).

## Quyết định kiến trúc

Với quyết định quan trọng, khó đảo ngược hoặc có nhiều phương án, lập hồ sơ quyết định kiến trúc (Architecture Decision Record, ADR) trong `decisions/`. Ví dụ tên tệp là `adr_001_invoice_amount_policy.md`. Ghi bối cảnh, phương án, quyết định, lý do, hệ quả, trạng thái và nguồn tham khảo. Công thức hóa đơn hiện còn chờ xác nhận nghiệp vụ.

## Hồ sơ bàn giao

1. Ghi commit, cấu hình, nền tảng, phụ thuộc, README, cài đặt và phục hồi. Dùng đường dẫn tương đối hoặc biến như `<PROJECT_ROOT>` cho thư mục kho và `<INFOBASE_PATH>` cho bản thử.
2. Đóng gói tài liệu yêu cầu, kiến trúc, dữ liệu, nghiệp vụ, quyền và hướng dẫn sử dụng phù hợp.
3. Đính kèm kế hoạch, kết quả, bằng chứng, hạn chế, lịch sử thay đổi và biên bản nghiệm thu. Nêu rõ phần còn thiếu.
4. Chỉ dẫn nơi quản lý riêng bản sao lưu, cách kiểm tra và phương án quay lui. Không đính kèm dữ liệu gốc vào Git.
