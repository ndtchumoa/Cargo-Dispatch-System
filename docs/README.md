# Tài liệu Cargo Transportation Management System

Bắt đầu với [đề cương](project/proposal.md) để hiểu bài toán hoặc [hướng dẫn dựng môi trường](guides/setup.md) để chạy trên bản thử. [Quy chuẩn phát triển](../rules.md) và [hướng dẫn AI](../AGENTS.md) áp dụng cho toàn kho.

## Tra cứu theo công việc

| Câu hỏi | Tài liệu chính |
| --- | --- |
| Dự án giải quyết vấn đề gì, đã đến giai đoạn nào? | [Đề cương](project/proposal.md) · [Lộ trình](project/roadmap.md) |
| Ai làm gì khi đơn đi qua nhiều chặng? | [Ca sử dụng](business/use_cases.md) · [Quy tắc nghiệp vụ](business/business_rules.md) |
| Đơn được ghi vào đâu, ai được sửa? | [Kiến trúc](technical/architecture.md) · [Từ điển dữ liệu](technical/data_dictionary.md) · [Phân quyền](technical/permissions.md) · [Rà soát phân công](technical/assignment_review.md) |
| Làm sao kiểm tra lại? | [Dựng môi trường](guides/setup.md) · [Kiểm thử](../qa/README.md) · [Lịch sử thay đổi](../changelog.md) |

## Từ đặc tả đến bàn giao

- **Phân tích.** Tra [yêu cầu](project/requirements.md), [thuật ngữ](business/glossary.md) và [ma trận truy vết](../qa/traceability_matrix.md).
- **Vận hành.** Xem [hướng dẫn người dùng](guides/user_guide.md), [triển khai bản thử](guides/deployment.md) và [sao lưu, phục hồi](guides/backup_recovery.md).
- **Phát triển.** Tra [hướng dẫn lập trình viên](technical/developer_guide.md) để tìm mô-đun và kiểm tra ảnh hưởng.
- **Bàn giao.** Đối chiếu [hạn chế](project/known_issues.md) với [biên bản đánh giá](../qa/acceptance_report.md).

## Quyết định kiến trúc

- [ADR-001 · Theo dõi theo chặng](decisions/adr_001_shipment_tracking_model.md) mô tả thiết kế hiện tại.
- [ADR-002 · Khoản phải thu](decisions/adr_002_invoice_amount_policy.md) ghi các phương án chờ quyết định.


Với quyết định quan trọng, khó đảo ngược hoặc có nhiều phương án, lập hồ sơ quyết định kiến trúc (Architecture Decision Record, ADR) trong `decisions/`. Ghi bối cảnh, phương án, quyết định, lý do, hệ quả, trạng thái và nguồn tham khảo. Công thức hóa đơn hiện còn chờ xác nhận nghiệp vụ.

## Hồ sơ bàn giao

1. Ghi commit, cấu hình, nền tảng, phụ thuộc, README, cài đặt và phục hồi. Dùng đường dẫn tương đối hoặc biến như `<PROJECT_ROOT>` cho thư mục kho và `<INFOBASE_PATH>` cho bản thử.
2. Đóng gói tài liệu yêu cầu, kiến trúc, dữ liệu, nghiệp vụ, quyền và hướng dẫn sử dụng phù hợp.
3. Đính kèm kế hoạch, kết quả, bằng chứng, hạn chế, lịch sử thay đổi và biên bản nghiệm thu. Nêu rõ phần còn thiếu.
4. Chỉ dẫn nơi quản lý riêng bản sao lưu, cách kiểm tra và phương án quay lui. Không đính kèm dữ liệu gốc vào Git.
