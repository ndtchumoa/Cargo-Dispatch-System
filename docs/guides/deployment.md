# Triển khai bản thử từ Git

**Phạm vi đề xuất.** Hướng dẫn cho infobase dạng tệp trên Windows với 1C:Enterprise Training 8.3.25.1560. [Biên bản lần xuất đầu](../../qa/test_results.md) chỉ xác minh bước tạo cơ sở trống, nạp, cập nhật và kiểm tra cấu hình. Chưa có chứng nhận triển khai sản xuất.

## Chuẩn bị

- Xác nhận commit được chọn, quyền đọc kho riêng tư và phiên bản Designer. Không mặc định có tag `v0.9.0`.
- Chọn thư mục mới, không chứa dữ liệu người dùng. Tách bản phát triển và kiểm thử. Nếu thay thế môi trường đang dùng, phải có [bản phục hồi đã thử](backup_recovery.md) và phê duyệt trước.
- Ghi lại mã commit, máy thử, thời điểm và người phụ trách. Tệp cấu hình không chứa tài khoản hay giao dịch gốc.

## Thứ tự thực hiện

1. Từ thư mục cha trống, lấy bản mã nguồn được duyệt. Thay `<COMMIT>` bằng mã thực tế.

```powershell
git clone https://github.com/ndtchumoa/Cargo-Transportation-Management.git
Set-Location Cargo-Transportation-Management
git switch --detach <COMMIT>
git rev-parse HEAD
git status -sb
```

2. Đối chiếu mã trả về. Dừng nếu sai commit hoặc có thay đổi ngoài dự kiến.
3. Làm theo [hướng dẫn nạp cấu hình](setup.md). Kiểm tra riêng nhật ký tạo infobase, cập nhật cơ sở dữ liệu và CheckConfig. Dừng tại bước lỗi và giữ log đã lọc ngoài Git.
4. Thiết lập tài khoản thử theo [ma trận quyền](../technical/permissions.md). Gắn tên đăng nhập của hai tài xế vào đúng nhân viên. Dựng dữ liệu nhỏ theo hướng dẫn cài đặt.
5. Thực hiện [hai luồng thử nhanh](../../qa/README.md). Đối chiếu số dư, đơn giao đủ và đơn hoàn trả. Ghi kết quả vào [biên bản](../../qa/test_results.md).

## Khi không đạt

Cách ly bản thử bị lỗi. Không chuyển người dùng sang bản này. Nếu môi trường cũ vẫn nguyên vẹn, giữ nguyên đường dẫn đang sử dụng. Nếu cần phục hồi dữ liệu, áp dụng [quy trình quay lui](backup_recovery.md). Chỉ xem xét phát hành sau khi [điều kiện nghiệm thu](../../qa/acceptance_report.md) được đáp ứng.
