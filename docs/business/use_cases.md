# Ca sử dụng

Dùng [dữ liệu thử](../guides/setup.md) gồm người gửi S, người nhận R, xe X và Y, nhân viên A1 và A2, tuyến A → B → C. Mỗi mã BR tham chiếu [quy tắc nghiệp vụ](business_rules.md). Kiểm tra quyền bằng [tài khoản đúng vai trò](../technical/permissions.md).

## UC-01 · Tiếp nhận đơn

**OrderIntakeClerk** chọn S, R và tuyến đang hoạt động. Nhập 100 kg vào ngày D, kiểm tra cước 25.000 rồi lưu. Đơn mới ở PendingProcessing. Nếu thiếu giá hoặc có nhiều mức phù hợp, kiểm tra bảng giá trước khi tiếp tục. Đối chiếu BR-01–03 và TC-01–02.

## UC-02 · Phân công chặng đầu

**Dispatcher** chọn chặng A → B, xe X, A1 và ca sáng. Thêm đơn UC-01 rồi ghi sổ. Xe chuyển sang trạng thái vận hành InTransit. Nếu vượt tải, đổi xe hoặc tách lô. Nếu trùng ca, chọn nhân viên khác. Kiểm tra BR-04–06 và TC-03–04, TC-11.

## UC-03 · Nhận và bàn giao tại B

**Driver A1** mở phân công đã ghi sổ, chọn đơn và xác nhận nhận hàng. Tại B, xác nhận giao chặng. Kiểm tra vận đơn A → B đã giao, đơn tổng vẫn InTransit và đúng một vận đơn chờ B → C. A2 không được xử lý phân công của A1. Đối chiếu BR-07–09 và TC-05, TC-10.

## UC-04 · Giao chặng cuối

**Dispatcher** phân Y và A2 cho B → C. **Driver A2** nhận hàng từ B và xác nhận giao tại C. Kiểm tra đơn Delivered, số dư của đơn về 0. Nếu chặng trước chưa giao, dừng tại bước phân công và đối chiếu vận đơn A → B. Áp dụng BR-06–09 và TC-06.

## UC-05 · Hoàn trả khi đang vận chuyển

Dùng một đơn riêng đã nhận hàng. **Driver** chọn báo trả và nhập lý do. Nếu chức năng bị tắt hoặc lý do trống, thao tác phải bị chặn. Khi hợp lệ, kiểm tra thời điểm trả, trạng thái Returned và nhật ký. Đơn không đi tiếp vào luồng lập hóa đơn. Đối chiếu BR-10 và TC-07.

## UC-06 · Lập hóa đơn và ghi nhận thanh toán

**Accountant** chọn S, thêm đơn UC-04 và kiểm tra tiền trước khi lưu. Nếu đơn chưa giao đủ, khác người gửi hoặc đã lập hóa đơn, loại dòng sai và kiểm tra lại liên kết. Khi nhận thanh toán, ghi nhận Paid và đối chiếu thời gian hoàn tất với báo cáo. Thử sửa danh sách đơn sau thanh toán. Áp dụng BR-11–12 và TC-08–09, TC-11.

## UC-07 · Đối chiếu hoạt động

**Director** xem hàng chờ tại B sau UC-03, rồi đối chiếu lại sau UC-04. Hai lượt giao trên hai xe tương ứng một đơn hoàn tất. Sau UC-06, so sánh phí, tổng hóa đơn và số đã thanh toán theo tuyến. Nếu chênh lệch, kiểm tra bộ lọc kỳ báo cáo và đơn vị đếm trước khi kết luận.

[TC-12](../../qa/test_plan.md) đo thêm hiệu năng của UC-02 theo kích thước lô. Ghi kết quả từng lần trong [biên bản](../../qa/test_results.md).
