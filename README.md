# Cargo Dispatch System

**Quản lý vận chuyển hàng hóa qua nhiều điểm trung chuyển trên nền tảng 1C:Enterprise**

[Đề cương](docs/proposal.md) · [Chạy trên máy](#chạy-trên-máy) · [Kết quả kiểm thử](qa/test-results.md) · [Lộ trình](docs/roadmap.md)

Cargo Dispatch System giúp nhân viên tiếp nhận tính cước, điều phối viên phân xe theo chặng và kế toán lập hóa đơn cho các đơn đã giao đủ.

Trên tuyến A → B → C, khi tài xế giao hàng tại B, hệ thống tạo vận đơn chờ cho chặng B → C. Điều phối viên có thể đổi xe và nhân viên ở B. Đơn hàng chỉ hoàn tất khi tất cả các chặng đã giao thành công.

## Chức năng

| Phân hệ | Công việc chính |
| --- | --- |
| **Enterprise** | Quản lý khách hàng, xe, nhân viên, điểm trung chuyển, tuyến và chặng. |
| **Customer Service** | Tiếp nhận đơn, tra giá theo ngày, khối lượng và khoảng cách. |
| **Dispatching** | Gom đơn, kiểm tra tải trọng, tình trạng xe và ca làm việc. |
| **Shipment Tracking** | Xác nhận nhận hàng, bàn giao tại điểm trung chuyển, giao cuối hoặc trả hàng. |
| **Finance** | Gom đơn theo người gửi, lập hóa đơn và ghi nhận thanh toán. |

## Kết quả kiểm thử

Đã nạp cấu hình vào infobase trống bằng 1C:Enterprise Training **8.3.25.1560** và cập nhật cấu trúc dữ liệu thành công. Designer không báo lỗi khi kiểm tra ba ngữ cảnh đã chọn. [12 ca nghiệp vụ](qa/test-plan.md) đang chờ chạy.

## Chạy trên máy

1. Cài 1C:Enterprise Training 8.3.25.1560 và Git. Tải kho mã bằng lệnh dưới đây.
2. Tạo một infobase trống, mở trong Designer rồi nạp cấu hình từ thư mục [src/cf](src/cf).
3. Cập nhật cấu hình cơ sở dữ liệu bằng F7, sau đó chạy 1C:Enterprise. Làm theo [hướng dẫn tạo dữ liệu thử](docs/setup.md).

```powershell
git clone https://github.com/ndtchumoa/Cargo-Dispatch-System.git
cd Cargo-Dispatch-System
```

Kho mã chứa cấu hình xuất từ Designer. Dữ liệu giao dịch, tài khoản và nhật ký máy cục bộ được giữ riêng.

## Tài liệu và mã nguồn

| Tài liệu | Nội dung |
| --- | --- |
| [Đề cương](docs/proposal.md) | Bài toán, phạm vi, mô hình và chỉ tiêu đánh giá |
| [Kiến trúc](docs/architecture.md) | Luồng ghi chứng từ, xử lý sự kiện và báo cáo |
| [Quy tắc nghiệp vụ](docs/business-rules.md) | 12 nhóm điều kiện và cách kiểm tra |
| [Từ điển dữ liệu](docs/data-dictionary.md) | Kiểu và ý nghĩa của 58 trường |
| [Ma trận quyền](docs/permissions.md) | Quyền từng vai trò và giới hạn theo tài xế |
| [Ca sử dụng](docs/use-cases.md) | 7 tình huống từ nhận đơn đến đối chiếu |
| [Lịch sử thay đổi](CHANGELOG.md) | Các mốc thay đổi của kho mã |
| [Dựng môi trường](docs/setup.md) | Phục hồi cấu hình và chuẩn bị dữ liệu |
| [Lộ trình](docs/roadmap.md) | Thứ tự công việc và tiêu chí hoàn thành |
| [Kịch bản](qa/test-plan.md) · [Kết quả](qa/test-results.md) | Dữ liệu đầu vào, điều kiện đạt và bằng chứng |
| [Quy tắc](RULES.md) · [Hướng dẫn tác nhân](AGENTS.md) | Quản lý thay đổi và bảo vệ infobase |
| [Mô-đun dùng chung](src/cf/CommonModules) · [Chứng từ](src/cf/Documents) · [Báo cáo](src/cf/Reports) | Cấu hình 1C gốc |

[Bản web Cargo Management System](https://github.com/ndtchumoa/Cargo-Management-System) được phát triển trong kho riêng.
