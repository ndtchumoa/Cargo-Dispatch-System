# Sao lưu và phục hồi infobase

**Quy trình đề xuất, chưa diễn tập phục hồi dữ liệu.** Nạp XML từ Git giúp dựng cấu hình trống. Để phục hồi giao dịch, cần bản sao lưu có dữ liệu tại đúng thời điểm. Hướng dẫn này dành cho bản thử dạng tệp.

## Sao lưu

1. Xác nhận quyền thao tác, đường dẫn nguồn, thời điểm chốt và nơi lưu ngoài Git. Nếu có người đang ghi dữ liệu, hoãn sao lưu đến khi đã kết thúc phiên và tác vụ liên quan.
2. Trên bản được phép sao lưu, ghi lại phiên bản nền tảng, commit, số đơn và hóa đơn, trạng thái một đơn đang đi và số dư tại điểm trung chuyển. Dùng mã mẫu trong hồ sơ chia sẻ.
3. Trong Designer, dùng chức năng xuất infobase ra tệp `.dt` mới. Không ghi đè bản gần nhất đã kiểm chứng. Lưu riêng tệp và quyền truy cập.
4. Trong PowerShell, thay đường dẫn ví dụ rồi ghi kích thước và mã kiểm tra vào sổ sao lưu ngoài Git.

```powershell
$backup = '<BACKUP_DIRECTORY>\cargo_test_snapshot.dt'
Get-Item -LiteralPath $backup | Select-Object Length, LastWriteTime
Get-FileHash -LiteralPath $backup -Algorithm SHA256
```

## Diễn tập phục hồi

1. So sánh SHA-256 với bản ghi khi xuất. Dừng nếu sai. Mã trùng chỉ cho biết tệp khớp, chưa chứng minh khả năng phục hồi.
2. Tạo infobase trống mới, đặt tên dễ phân biệt và kiểm tra lại đường dẫn đích trong Designer. Nạp tệp `.dt` vào **bản trống**. Thao tác này thay thế dữ liệu ở đích.
3. Mở lại bản phục hồi, kiểm tra đăng nhập, phân quyền, số chứng từ, một liên kết đơn–hóa đơn, một vận đơn chờ và số dư đã ghi trước khi xuất. Chọn ví dụ phù hợp nếu bộ mẫu chưa có hóa đơn.
4. Ghi thời gian phục hồi, thời điểm dữ liệu mới nhất, sai lệch và bằng chứng. Khi một đối chiếu thất bại, đánh dấu chưa đạt và giữ bản sao tốt trước đó.

## Quyết định quay lui

Khi bản mới không đạt, dừng ghi trên môi trường chịu ảnh hưởng và giữ lại bản lỗi để đối soát. Xác định các giao dịch sau mốc sao lưu có thể mất. Chỉ chuyển sang bản đã phục hồi sau khi chủ dữ liệu xác nhận phương án xử lý phần chênh lệch. Không tự nhập lại chứng từ nếu chưa kiểm tra trùng.
