# Hướng dẫn phát triển

Đọc [quy chuẩn](../../rules.md) và [hướng dẫn AI](../../AGENTS.md) trước khi thao tác. Bản xuất từ Designer nằm tại [src/cf](../../src/cf). Dùng [bản thử riêng](../guides/setup.md) cho kiểm tra cấu hình.

## Tìm điểm xử lý

| Tình huống | Nơi bắt đầu | Nơi đối chiếu |
| --- | --- | --- |
| Cước hiển thị khác cước lưu | [Order](../../src/cf/Documents/Order/Ext/ObjectModule.bsl) | [FreightRates](../../src/cf/CommonModules/FreightRates/Ext/Module.bsl), ngày hiệu lực và hai cận giá |
| Xe bị giữ sau chuyến | [Assignment](../../src/cf/Documents/Assignment/Ext/ObjectModule.bsl) | [DispatchRules](../../src/cf/CommonModules/DispatchRules/Ext/Module.bsl), vận đơn còn mở và phân công mới hơn |
| Thiếu vận đơn chờ | [TrackingServices](../../src/cf/CommonModules/TrackingServices/Ext/Module.bsl) | [WaybillDetail](../../src/cf/Documents/WaybillDetail/Ext/ObjectModule.bsl) rồi [WaybillCascade](../../src/cf/CommonModules/WaybillCascade/Ext/Module.bsl) |
| Tổng tiền khác dự kiến | [InvoiceServices](../../src/cf/CommonModules/InvoiceServices/Ext/Module.bsl) | [Invoice](../../src/cf/Documents/Invoice/Ext/ObjectModule.bsl), [PrintForms](../../src/cf/CommonModules/PrintForms/Ext/Module.bsl) và báo cáo |
| Không thấy lệnh hoặc bản ghi | [SessionModule](../../src/cf/Ext/SessionModule.bsl) | [Vai trò](../../src/cf/Roles) và quyền theo bản ghi |

## Quy trình kiểm tra

Chạy từ gốc kho. Các lệnh sau chỉ đọc trạng thái.

```powershell
git status -sb
git diff --stat
git diff --cached --stat
git diff HEAD -- src/cf
git rev-parse HEAD:src/cf
```

1. Ghi lại commit và thay đổi có sẵn. Tra [ma trận](../../qa/traceability_matrix.md) để chọn ca bị ảnh hưởng. Xác định dữ liệu đầu và kết quả mong đợi trước khi sửa.
2. Khi được phép thay đổi cấu hình, chọn một nơi chỉnh sửa. Với Designer, xuất phân cấp ra thư mục riêng và so sánh từng đối tượng. Với BSL, nạp vào infobase phát triển biệt lập trước khi xuất lại. Không trộn hai nguồn đang chỉnh dở.
3. Soát thay đổi UUID, tên, quyền và xuống dòng ngoài dự kiến. Kiểm tra cấu hình, thử quy trình trên bản kiểm thử, ghi [kết quả](../../qa/test_results.md) và các hạn chế.
4. Với tài liệu, kiểm tra cả tệp chưa theo dõi bằng `git status -uall`. So sánh lại trạng thái `src/cf`. Xem [quy trình Git](../../rules.md#git) trước mọi thao tác công bố.

## Ví dụ khoanh vùng lỗi

Nếu chặng A → B đã giao nhưng hàng không xuất hiện ở B, đối chiếu trạng thái ghi sổ, thứ tự của B → C, kết quả tìm vận đơn có sẵn và số dư theo chặng. Nếu vận đơn chờ đã tồn tại, kiểm tra bộ lọc báo cáo trước khi kết luận thiếu chứng từ. Không tạo thêm vận đơn để che sai lệch.
