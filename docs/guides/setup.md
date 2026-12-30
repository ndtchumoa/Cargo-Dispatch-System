# Dựng môi trường thử

Dùng 1C:Enterprise Training 8.3.25.1560 trên Windows. Bản xuất XML và BSL nằm trong [src/cf](../../src/cf). Không cần tệp sao lưu để dựng cấu trúc.

## Phục hồi từ Git

Mở PowerShell tại thư mục gốc repo. Đoạn lệnh tạo thư mục mới có tên ngẫu nhiên. Đóng các phiên Designer đang dùng bản thử trước khi nạp lại.

```powershell
$app = Join-Path ${env:ProgramFiles(x86)} '1cv8t\8.3.25.1560\bin\1cv8t.exe'
$cf = (Resolve-Path .\src\cf).Path
$root = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid().ToString()))
$ib = Join-Path $root 'ib'
Write-Output $ib
function Invoke-CargoDesigner([string]$options, [string]$log) {
    $path = Join-Path $root $log
    $p = Start-Process $app -ArgumentList "$options /DisableStartupDialogs /DisableStartupMessages /Out `"$path`"" -Wait -PassThru -WindowStyle Hidden
    Get-Content $path
    if ($p.ExitCode -ne 0) { throw "1C exit $($p.ExitCode)" }
}
Invoke-CargoDesigner "CREATEINFOBASE `"File=$ib`"" 'create.log'
Invoke-CargoDesigner "DESIGNER /F `"$ib`" /LoadConfigFromFiles `"$cf`" /UpdateDBCfg" 'load.log'
Invoke-CargoDesigner "DESIGNER /F `"$ib`" /CheckConfig -Server -ThinClient -ExternalConnection" 'check.log'
```

Thêm đường dẫn in ra ở biến `$ib` vào danh sách infobase có sẵn trong launcher. Bản thử nằm trong thư mục tạm và có thể bị hệ điều hành dọn dẹp.

## Dữ liệu kiểm thử thủ công

1. Tạo hai khách hàng S và R, hai nhân viên A1 và A2, hai xe hoạt động X và Y tải trọng 1.000 kg. Gắn tên tài khoản tương ứng cho từng tài xế khi thử quyền.
2. Tạo ba điểm A, B, C. Tạo tuyến hoạt động A → C gồm A → B dài 20 km và B → C dài 30 km.
3. Chọn ngày D. Từ D−1, áp dụng khoảng cự ly [0,100) km với ba mức khối lượng [0,100), [100,200), [200,2000) kg có đơn giá lần lượt 2, 3, 4. Từ D đổi mức thứ hai thành 5 với cùng mã bậc.
4. Tạo đơn S gửi R nặng 100 kg ngày D. Cước dự kiến bằng 100 × 50 × 5 = 25.000. Tách bản thử theo nhóm ca để tránh dùng lại xe đang bận.

## Dữ liệu mô phỏng tùy chọn

[DemoData](../../src/cf/CommonModules/DemoData/Ext/Module.bsl) sinh mặc định 64 đơn từ 03/08/2026 với seed 20261014. Dùng một infobase riêng có đủ xe cho hàng đến 1.500 kg và biểu giá hiệu lực trong cả kỳ. Nếu kỳ đã có đơn, bộ sinh dừng. Ghi lại số thành công và lỗi trước khi thử lại. Bật AllowReturns trên bản thử trước khi chạy. Dùng `DemoData.Generate(8)` để thử lô nhỏ. Xem [dữ liệu nền và phân bố](../../qa/demo_experiments.md). Chế độ đặc quyền của bộ sinh không kiểm chứng quyền người dùng.
