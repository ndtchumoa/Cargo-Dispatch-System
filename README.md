# Cargo Transportation Management System

**Xây dựng hệ thống quản lý vận chuyển hàng hóa trên nền tảng 1C:Enterprise**

[Đề cương](docs/project/proposal.md) · [Kết quả](#kết-quả-kiểm-thử) · [Chạy trên máy](#chạy-trên-máy) · [Tài liệu](#tài-liệu-và-mã-nguồn)

Cargo Transportation Management System (CTMS) giúp nhân viên tiếp nhận tính cước, điều phối viên phân xe theo chặng và kế toán lập hóa đơn cho các đơn đã giao đủ.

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

**v0.9.3 đang trình duyệt phát hành theo ngoại lệ TC-11.** Ngày 2027-01-02, Designer đã nạp bản sửa phân công vào infobase trống, cập nhật cơ sở dữ liệu và [kiểm tra cấu hình](qa/test_results.md#kiểm-tra-cấu-hình-v093) thành công. Ngày 2027-01-03, trong 66 ca của vòng này, 60 ca đạt, gồm [TC-15.A từ clone sạch](qa/evidence/v0_9_3/tc_15/tc_15_clean_clone.md) tại `39392dd`. Sáu ca TC-11 bị chặn do giới hạn hai phiên. Hai luồng nghiệp vụ chạy phía máy chủ. Xem [điều kiện nghiệm thu](qa/acceptance_report.md).

**Các lần thử trước.** Đã nạp cấu hình vào infobase trống bằng 1C:Enterprise Training **8.3.25.1560** và cập nhật cấu trúc dữ liệu thành công. Designer không báo lỗi khi kiểm tra ba ngữ cảnh đã chọn. [Kiểm thử lại](qa/test_results.md) xác nhận hoàn trả trong ngày và quyền nhận hàng của tài xế. Đã đối soát [hai lô 8 và 64 đơn](qa/demo_experiments.md). Hai luồng thử nhanh đạt khi dựng từ commit `60c277a`. Kiểm thử đồng thời còn bị giới hạn kết nối.

[Xem biên bản kiểm thử](qa/test_results.md) · [Kịch bản TC-01–16](qa/test_plan.md)

## Chạy trên máy

1. Cài 1C:Enterprise Training 8.3.25.1560 và Git. Tải kho mã bằng lệnh dưới đây.
2. Tạo một infobase trống, mở trong Designer rồi nạp cấu hình từ thư mục [src/cf](src/cf).
3. Cập nhật cấu hình cơ sở dữ liệu bằng F7, sau đó chạy 1C:Enterprise. Làm theo [hướng dẫn tạo dữ liệu thử](docs/guides/setup.md).

```powershell
git clone https://github.com/ndtchumoa/Cargo-Transportation-Management.git
cd Cargo-Transportation-Management
```

Kho mã chứa cấu hình xuất từ Designer. Dữ liệu giao dịch, tài khoản và nhật ký máy cục bộ được giữ riêng.

## Tài liệu và mã nguồn

| Tài liệu | Nội dung |
| --- | --- |
| [Yêu cầu](docs/project/requirements.md) · [Truy vết](qa/traceability_matrix.md) | Điều kiện kiểm tra và liên kết với từng ca |
| [Hướng dẫn sử dụng](docs/guides/user_guide.md) · [Thuật ngữ](docs/business/glossary.md) | Thao tác theo vai trò |
| [Phát triển](docs/technical/developer_guide.md) · [Triển khai](docs/guides/deployment.md) · [Phục hồi](docs/guides/backup_recovery.md) | Quy trình trên bản thử |
| [Hạn chế](docs/project/known_issues.md) · [Nghiệm thu](qa/acceptance_report.md) | Bằng chứng và các điểm chờ xác nhận |
| [Đề cương](docs/project/proposal.md) | Bài toán, phạm vi, mô hình và chỉ tiêu đánh giá |
| [Kiến trúc](docs/technical/architecture.md) | Luồng ghi chứng từ, xử lý sự kiện và báo cáo |
| [Quy tắc nghiệp vụ](docs/business/business_rules.md) | 12 nhóm điều kiện và cách kiểm tra |
| [Từ điển dữ liệu](docs/technical/data_dictionary.md) | Kiểu và ý nghĩa của 58 trường |
| [Ma trận quyền](docs/technical/permissions.md) | Quyền từng vai trò và giới hạn theo tài xế |
| [Ca sử dụng](docs/business/use_cases.md) | 7 tình huống từ nhận đơn đến đối chiếu |
| [Lịch sử thay đổi](changelog.md) | Các mốc thay đổi của kho mã |
| [Dựng môi trường](docs/guides/setup.md) | Phục hồi cấu hình và chuẩn bị dữ liệu |
| [Lộ trình](docs/project/roadmap.md) | Thứ tự công việc và tiêu chí hoàn thành |
| [Kịch bản](qa/test_plan.md) · [Kết quả](qa/test_results.md) | Dữ liệu đầu vào, điều kiện đạt và bằng chứng |
| [Quy tắc](rules.md) · [Hướng dẫn AI](AGENTS.md) | Quản lý thay đổi và bảo vệ infobase |
| [Mô-đun dùng chung](src/cf/CommonModules) · [Chứng từ](src/cf/Documents) · [Báo cáo](src/cf/Reports) | Cấu hình 1C gốc |

### Cấu trúc lưu trữ

| Thư mục | Nội dung |
| --- | --- |
| [src/cf](src/cf) | Cấu hình 1C xuất từ Designer, gồm XML, BSL và hình ảnh |
| [docs](docs/README.md) | Đề cương, kiến trúc, nghiệp vụ và hướng dẫn triển khai |
| [qa](qa/README.md) | Kế hoạch kiểm thử và biên bản thực hiện |

[Bản web Cargo Management System](https://github.com/ndtchumoa/Cargo-Management-System) được phát triển trong kho riêng.
