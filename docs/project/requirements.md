# Yêu cầu hệ thống

**Trạng thái đề xuất (Proposed).** Bản đặc tả được tổng hợp từ cấu hình `5b9176b`, [ca sử dụng](../business/use_cases.md) và [quy tắc nghiệp vụ](../business/business_rules.md). Các mã dưới đây dùng để truy vết. Chủ dự án chưa phê duyệt phạm vi phát hành.

Đơn vị theo dõi là đơn hàng từ người gửi đến người nhận. Một phân công có thể chở nhiều đơn trên một chặng. Mỗi lần đổi xe cần bảo toàn quan hệ giữa đơn, chặng và người phụ trách. Phạm vi dùng tuyến định sẵn. Tối ưu tuyến, GPS và đối soát thu hộ chưa thuộc bộ yêu cầu này.

## Yêu cầu chức năng (FR)

| Mã | Chức năng | Điều kiện kiểm tra |
| --- | --- | --- |
| FR-01 | Tiếp nhận đơn | Từ chối khi người gửi trùng người nhận, khối lượng không dương hoặc giá trị khai báo âm. Đơn mới hợp lệ ở trạng thái chờ. |
| FR-02 | Kiểm tra tuyến | Chỉ nhận tuyến hoạt động với các chặng nối liên tục, thứ tự từ 1 và chiều dài dương. |
| FR-03 | Tính cước | Chọn duy nhất một bậc theo ngày, kg và km. Tính đúng tại biên giá và khi đổi ngày hiệu lực. |
| FR-04 | Phân công | Cho phép đúng tải, chặn quá tải, xe bận và nhân viên trùng ca. |
| FR-05 | Nhận hàng | Gắn vận đơn với phân công đã ghi sổ của đúng chặng và nhân viên. Chặng sau chỉ nhận khi chặng trước hoàn tất. |
| FR-06 | Trung chuyển | Giao tại B tạo đúng một vận đơn chờ cho B → C. Đơn tổng vẫn đang vận chuyển. |
| FR-07 | Giao cuối | Chỉ sau khi giao đủ chặng, đơn chuyển Delivered và số dư của đơn bằng 0. |
| FR-08 | Hoàn trả | Từ chối khi tắt chức năng hoặc thiếu lý do. Lượt hợp lệ lưu lý do, thời điểm và trạng thái Returned. |
| FR-09 | Lập hóa đơn | Chỉ nhận đơn đã giao đủ của cùng người gửi, chưa có hóa đơn và không trùng dòng. |
| FR-10 | Thanh toán | Ghi nhận Paid, thời điểm hoàn tất và chặn sửa danh sách đơn sau thanh toán. |
| FR-11 | Xác định khoản phải thu | Chủ nghiệp vụ xác nhận thành phần số tiền. Tổng phải khớp trên hóa đơn, bản in và báo cáo. |
| FR-12 | Đối chiếu báo cáo | Một đơn hai chặng phải truy được hàng chờ, lượt vận chuyển theo xe và tiền theo tuyến mà không đếm hai đơn. |

## Yêu cầu phi chức năng (NFR)

| Mã | Thuộc tính | Điều kiện kiểm tra |
| --- | --- | --- |
| NFR-01 | Kiểm soát quyền | Tài xế chỉ được thay đổi trạng thái cho phân công của mình. Thử cả tài khoản không gắn nhân viên. |
| NFR-02 | Toàn vẹn đồng thời | Khi hai phiên tranh cùng xe hoặc cùng đơn lập hóa đơn, chỉ một thao tác thành công, liên kết còn nhất quán. |
| NFR-03 | Hiệu năng | Ghi trung vị, p95 và số truy vấn theo từng cỡ lô trước khi đề xuất ngưỡng. |
| NFR-04 | Khả năng tái lập | Từ bản clone sạch, nạp vào infobase trống, cập nhật, kiểm tra cấu hình và hoàn thành hai luồng thử nhanh. |

## Điều kiện chốt phạm vi

Xác nhận danh sách yêu cầu thuộc phiên bản, đánh dấu luồng chính và quy tắc quan trọng, giải quyết [chính sách khoản phải thu](../decisions/adr_002_invoice_amount_policy.md) và phê duyệt ngưỡng hiệu năng sau khi đo. Xem [ma trận truy vết](../../qa/traceability_matrix.md) để nhận diện phần chưa có kiểm thử.
