# Phiếu chạy thử v0.9.3

Bản dùng khi thao tác trên máy, trích từ [bộ ca gốc](test_cases.md). Khi bắt đầu có 60 ca chưa chạy và 6 ca TC-11 bị chặn. Dùng [biên bản](test_results.md) để tra trạng thái mới nhất. Mỗi ô trống dành cho quan sát thật. Không đánh dấu đạt chỉ vì CheckConfig thành công.

## Chuẩn bị một lượt

1. Dựng [infobase thử riêng](../docs/guides/setup.md) bằng đúng bản cần kiểm tra. Với bản sửa chưa commit, nạp từ thư mục làm việc và đối chiếu [bốn mã Git](test_results.md#kiểm-tra-cấu-hình-v093). Clone từ Git hiện chưa chứa bản sửa này.
2. Tạo [dữ liệu chuẩn và bảng giá](test_cases.md#dữ-liệu-và-cách-chạy). Chọn ngày D cụ thể. Đơn S gửi R nặng 100 kg, khai báo 0 VND, đi A → B → C dài 20 + 30 km, cước ngày D là 25.000 VND. X và Y rảnh, tải 1.000 kg. A1 và A2 dùng hai tài khoản riêng.
3. Mỗi ca dùng bộ chứng từ riêng trừ khi có chỉ dẫn tiếp tục. Ghi số chứng từ để tìm lại. [Điều phối viên](../docs/guides/user_guide.md) ghi sổ Assignment. Tài xế chọn đúng dòng, dùng **Confirm pickups** khi nhận, **Mark delivered** khi giao và **Report return** khi hoàn trả.
4. Có thể bắt đầu với TC-03.G. Chụp phiếu đã ghi sổ và đơn tuyến A → B → C, sau đó chụp thông báo khi đổi tuyến. Đóng và mở lại đơn để xác minh tuyến cũ còn nguyên. Hủy ghi sổ khi chưa có vận đơn, đổi lại tuyến, lưu và mở lại để chụp tuyến mới cùng cước.

## Ghi bằng chứng

- Dùng **Win + Shift + S**, lưu ảnh PNG theo thứ tự trước thao tác, thông báo hoặc kết quả, sau khi mở lại. Ví dụ từ gốc kho là `qa/evidence/v0_9_3/tc_03/tc_03_g_01_before.png`, rồi `tc_03_g_02_error.png`, `tc_03_g_03_reload.png` và `tc_03_g_04_after_undo.png`. Thêm mã lượt khi chạy lại. Giữ ảnh gốc ngoài Git, chỉ đưa bản đã che thông tin riêng vào hồ sơ.
- Ca từ chối đạt khi hệ thống chặn đúng lý do và dữ liệu không đổi. Nếu bị chặn ngay lúc nhập, ghi rõ chưa đến bước ghi sổ. Nếu không tạo được tiền đề, lưu ảnh hoặc log trở ngại và ghi `Blocked`. Không sửa trực tiếp database để ép điều kiện.
- Đối chiếu phiếu, vận đơn, xe và số dư `ShipmentStatusByPoint` theo đơn khi có liên quan. Ghi số thực tế, kể cả khi khác mong đợi. Nếu không đọc được sổ, ghi rõ phần chưa xác minh.
- Sao chép mẫu dưới vào phần v0.9.3 của [biên bản](test_results.md) cho mỗi mã. Tách mã khỏi dòng tổng hợp và giảm số ca còn lại để không đếm trùng. Ghi `Passed` khi đủ bằng chứng, `Failed` khi có sai lệch, `Not Run` nếu chưa thực hiện. Giữ lịch sử khi thử lại.

~~~markdown
#### TC-03.G · Lượt …

- Ngày giờ và múi giờ … · Commit và thay đổi chưa commit … · Nền tảng … · Vai trò …
- Dữ liệu, mã đơn, phiếu và trạng thái đầu …
- Mong đợi đổi tuyến bị chặn trước khi hủy ghi sổ và được lưu sau khi hủy.
- Thực tế khi lưu … · Sau mở lại … · Sau hủy ghi sổ … · Cước …
- Kết luận … · Sai lệch hoặc lý do bị chặn …
- [Ảnh trước](evidence/v0_9_3/tc_03/tc_03_g_01_before.png) · Các ảnh và log còn lại …
~~~

## Danh sách thực hành

[Phân công](#phân-công) · [Nhận, giao và trả hàng](#nhận-giao-và-trả-hàng) · [Đơn, tuyến và cước](#đơn-tuyến-và-cước) · [Hóa đơn và quyền](#hóa-đơn-và-quyền) · [Vận hành](#vận-hành) · [Hai phiên](#hai-phiên)

### Phân công

17 ca. Chụp phiếu và trạng thái xe trước và sau. Với TC-04.F, giữ cả ảnh lúc chỉ đơn đầu đã giao và lúc cả hai đã giao.

| Mã và mục tiêu | Chuẩn bị | Thao tác | Cần thấy | Thực tế, trạng thái và tệp |
| --- | --- | --- | --- | --- |
| **TC-03.A** · Ghi sổ dưới tải | Hai đơn 600 và 399,99 kg | Thêm cả hai vào phiếu chuẩn, ghi sổ | Tổng 999,99 kg, phiếu đã ghi sổ, X chuyển sang `InTransit`. |   |
| **TC-03.B** · Cho phép đúng tải | X tải 1.000 kg | Ghi sổ phiếu có hai đơn 600 và 400 kg | Thành công với đúng 1.000 kg, X chuyển sang `InTransit`. |   |
| **TC-03.C** · Chặn vượt tải | X tải 1.000 kg | Thử hai lô độc lập 600 + 400,01 kg và 600 + 401 kg | Từ chối cả hai, X rảnh và A1 chưa bị chiếm ca. |   |
| **TC-03.D** · Chặn dòng trùng | Một đơn chờ | Thêm cùng đơn hai lần rồi lưu phiếu | Báo dòng trùng, không ghi phiếu, X vẫn rảnh. |   |
| **TC-03.E** · Kiểm tra điều kiện ghi sổ | Phiếu chuẩn | Mỗi lượt bỏ riêng xe, nhân viên, ca hoặc toàn bộ dòng đơn rồi ghi sổ | Từ chối từng lượt, không giữ xe hoặc chiếm ca. |   |
| **TC-03.F** · Giữ tải sau phân công | Phiếu 600 + 350 kg đã ghi sổ, chưa nhận | Sửa đơn 350 thành 450 kg, lưu rồi tính lại tổng trên phiếu | Chặn sửa khi phiếu đang mở, tổng vẫn 950 kg và cước không đổi. Sau khi hủy ghi sổ hợp lệ, cho sửa đơn và chặn ghi sổ lại nếu tổng vượt tải. |   |
| **TC-03.G** · Đổi tuyến trên đơn đã phân công | Phiếu chuẩn đã ghi sổ, chưa nhận hàng. Tuyến A → P → C cũng hoạt động, dài 50 km | Giữ 100 kg, đổi tuyến trên đơn rồi lưu. Hủy ghi sổ hợp lệ và thử lại | Lần đầu bị chặn, đơn và phiếu vẫn cùng chặng A → B. Sau hủy và khi không còn phiếu mở, đổi được tuyến, cước vẫn 25.000 VND. |   |
| **TC-03.H** · Sửa chặng từ danh mục tuyến | Như TC-03.G, dùng bản sao tuyến riêng | Thay B bằng P trong tuyến đang dùng, giữ nguyên độ dài. Mở lại phiếu rồi nhận hàng | Chặn sửa hoặc giữ phiên bản tuyến cũ cho đơn. Vận đơn đầu vẫn A → B, không nhảy sang P hay mất chặng. |   |
| **TC-04.A** · Phân biệt ca và ngày | A1 đã được phân X sáng D | Dùng Y và A1, thử riêng chiều D và sáng D+1 | Cả hai lượt hợp lệ, không báo trùng ca. |   |
| **TC-04.B** · Chặn trùng nhân viên | A1 đã được phân X sáng D | Ghi sổ phiếu khác dùng Y, A1 sáng D | Báo trùng ca, Y vẫn rảnh, phiếu đầu giữ nguyên. |   |
| **TC-04.C** · Chặn xe đang bận | X đang vận chuyển với A1 | Dùng X và A2 trên phiếu mới rồi ghi sổ | Từ chối phiếu mới, X vẫn thuộc chuyến trước. |   |
| **TC-04.D** · Chặn xe không hoạt động | X rảnh trên sổ vận hành | Thử riêng trạng thái danh mục `Maintenance` và `Inactive`, ghi sổ | Từ chối từng lượt, không chuyển X sang `InTransit`. |   |
| **TC-04.E** · Xử lý trạng thái xe mâu thuẫn | Bản thử có X `Active` trong danh mục nhưng `Inactive` trong sổ | Ghi sổ phiếu chuẩn, đọc lại cả hai nguồn và kiểm tra ca. Thử thêm Maintenance và bản ghi trống | Từ chối, giữ nguyên trạng thái và không chiếm ca. Đối chứng với xe chưa có bản ghi hoặc sổ Active phải thành công nếu các điều kiện khác hợp lệ. |   |
| **TC-04.F** · Giữ xe khi còn đơn chưa nhận | Phiếu X có hai đơn cùng chặng, chỉ nhận đơn thứ nhất | Giao đơn thứ nhất tại B, thử phân X cho A2 trên phiếu khác. Nhận và giao nốt đơn thứ hai | X vẫn bận và không thể phân lại giữa hai lượt. Đơn thứ hai nhận được trên phiếu cũ. X chỉ rảnh sau khi hết việc, mỗi đơn có đúng một lượt chờ ở B. |   |
| **TC-04.G** · Bảo toàn trạng thái bảo trì | Phiếu X đã ghi sổ, chưa nhận hàng | Chuyển sổ vận hành sang `Maintenance` theo quy trình được phép, hủy ghi sổ rồi thử phân lại | Hủy không ghi đè bảo trì thành `Active`. Không còn giữ ca theo phiếu đã hủy, X vẫn không đủ điều kiện nhận chuyến. Nếu không tạo được tiền đề, ghi `Blocked`. |   |
| **TC-04.H** · Xe đánh dấu xóa | Phiếu nháp hợp lệ, X còn `Active` | Đánh dấu xóa X sau khi chọn xe, thử ghi sổ. Bỏ dấu rồi thử lại | Lượt đầu bị chặn, không giữ ca. Lượt sau thành công và chỉ X chuyển sang bận. |   |
| **TC-04.I** · Nhân viên đánh dấu xóa | Phiếu nháp hợp lệ với A1 | Đánh dấu xóa A1 sau khi chọn, thử ghi sổ. Thay bằng A2 hợp lệ rồi thử lại | Lượt đầu không giữ xe hoặc ca A1. Lượt sau chỉ ghi nhận A2 và X. |   |

### Nhận, giao và trả hàng

11 ca. Ghi giờ nhận, giờ kết thúc, số vận đơn từng chặng và số dư. Giữ cùng đơn cho TC-05.A → TC-05.B → TC-06.A → TC-09.B.

| Mã và mục tiêu | Chuẩn bị | Thao tác | Cần thấy | Thực tế, trạng thái và tệp |
| --- | --- | --- | --- | --- |
| **TC-05.A** · Nhận hàng lần đầu | Phiếu chuẩn đã ghi sổ | A1 nhận đơn lúc 08:00, mở vận đơn | Vận đơn A → B gắn đúng phiếu và giờ nhận. Đơn và vận đơn đều `InTransit`, số dư 1. |   |
| **TC-05.B** · Bàn giao tại B | Tiếp TC-05.A | Giao tại B lúc 10:00, mở báo cáo hàng chờ | A → B đã giao. Có đúng một vận đơn B → C đang chờ, chưa có phiếu hay giờ nhận. Đơn vẫn `InTransit`, số dư 1 tại B, X rảnh. |   |
| **TC-05.C** · Chặn nhận sai phiếu | Một phiếu nháp và một phiếu đã ghi sổ | Thử nhận từ phiếu nháp, sau đó nhận đơn ngoài danh sách phiếu đã ghi sổ | Cả hai bị chặn, không sinh vận đơn hoặc số dư. |   |
| **TC-05.D** · Chặn hủy phiếu đã nhận hàng | Tiếp TC-05.A | Thử hủy ghi sổ phiếu của A1 | Phiếu vẫn đã ghi sổ, vận đơn còn liên kết, X vẫn bận. |   |
| **TC-05.E** · Chống lặp bàn giao | Tiếp TC-05.B | Thử xác nhận lại cùng lượt giao tại B, tải lại vận đơn và báo cáo | Dù thao tác bị chặn hay được xử lý lại, vẫn chỉ có một vận đơn chờ và số dư 1 tại B. |   |
| **TC-06.A** · Giao chặng cuối | Tiếp TC-05.B | Phân Y và A2 cho B → C, nhận lúc 13:00, giao lúc 17:00 | Đơn `Delivered`, không còn vận đơn mở, số dư 0, Y rảnh, đơn đủ điều kiện lập hóa đơn. |   |
| **TC-06.B** · Giải phóng xe đúng lúc | X chở hai đơn đã nhận | Giao đơn thứ nhất tại B, kiểm tra X, sau đó giao đơn thứ hai | X vẫn bận sau lượt đầu, chỉ trở về `Active` khi cả hai đã kết thúc chặng. |   |
| **TC-06.C** · Chặn bỏ chặng | A → B chưa giao | Ghi sổ phiếu Y và A2 cho B → C, thử nhận nếu có thể | Chặn trước khi nhận, không phát sinh vận đơn đang đi trên B → C. |   |
| **TC-06.D** · So sánh giờ nhận và giờ giao | A → B nhận lúc 08:00:00 | Thử giao lúc 07:59:59 và 08:00:00 cùng ngày trên hai đơn độc lập | Chặn lượt sớm một giây. Lượt bằng giờ nhận hợp lệ, tạo đúng một vận đơn chờ. |   |
| **TC-07.A** · Hoàn trả hợp lệ | Đơn đang đi, bật `AllowReturns` | Nhập lý do “Người nhận từ chối”, xác nhận trả sau giờ nhận, xem nhật ký | Lưu lý do và `ReturnTime`, đơn `Returned`, có sự kiện `Shipment.OrderReturned`, số dư 0, không tạo chặng tiếp. |   |
| **TC-07.B** · Kiểm soát quyền hoàn trả | Đơn đang đi | Tắt `AllowReturns` và nhập lý do, thử trả. Bật lại rồi thử trả khi thiếu lý do | Cả hai bị chặn. Đơn vẫn đang đi, số dư 1, chưa ghi giờ trả. |   |

### Đơn, tuyến và cước

21 ca. Chụp dữ liệu đầu vào, ngày hiệu lực, bậc giá và cước hoặc thông báo từ chối.

| Mã và mục tiêu | Chuẩn bị | Thao tác | Cần thấy | Thực tế, trạng thái và tệp |
| --- | --- | --- | --- | --- |
| **TC-13.A** · Tiếp nhận đơn | Đơn chuẩn, quyền tiếp nhận | Nhập đơn, lưu, mở lại | Thêm đúng một đơn `PendingProcessing`, cước 25.000 VND, chưa có hóa đơn. |   |
| **TC-13.B** · Chặn hai bên trùng nhau | Đơn chuẩn | Đổi người nhận thành S rồi lưu | Từ chối vì người gửi trùng người nhận, số đơn không tăng. |   |
| **TC-13.C** · Kiểm tra trường bắt buộc | Đơn chuẩn | Lần lượt bỏ người gửi và người nhận, thử lưu từng lượt | Báo đúng trường thiếu và chặn lưu. |   |
| **TC-13.D** · Kiểm tra ngưỡng 0 kg | Đơn chuẩn | Nhập 0 kg và thử lưu | Từ chối khối lượng bằng 0. |   |
| **TC-13.E** · Kiểm tra số âm nhỏ nhất theo bước nhập | Đơn chuẩn | Nhập −0,01 kg, kiểm tra giá trị hiển thị trước khi lưu | Không chấp nhận số âm, ghi rõ bước chặn. |   |
| **TC-13.F** · Kiểm tra giá trị khai báo | Đơn chuẩn | Thử −1 VND, sau đó thử 0 VND trên đơn riêng | Không nhận giá trị âm. Cho phép 0 VND, cước vẫn 25.000 VND. |   |
| **TC-13.G** · Chặn khách đã đánh dấu xóa | Khách thử đã đánh dấu xóa | Thử chọn khách đó làm người gửi rồi người nhận trong hai lượt | Không cho chọn hoặc chặn lưu đơn. |   |
| **TC-14.A** · Cộng đủ chiều dài tuyến | Hai chặng chuẩn, số thứ tự 1 và 2 | Chọn tuyến, tính cước, lưu đơn | Tổng 50 km, cước 25.000 VND, đơn lưu thành công. |   |
| **TC-14.B** · Chặn tuyến ngừng hoạt động | Tuyến chuẩn ở trạng thái `Suspended` | Chọn tuyến cho đơn mới và thử lưu | Không phát sinh đơn trên tuyến ngừng hoạt động. |   |
| **TC-14.C** · Chặn tuyến rỗng | Tuyến hoạt động chưa có chặng | Chọn tuyến và lưu đơn | Báo tuyến thiếu chặng, không lưu đơn cước 0. |   |
| **TC-14.D** · Phát hiện tuyến đứt đoạn | A → B rồi X1 → C, X1 khác B và C | Lưu chặng, nếu thành công thử lưu đơn trên tuyến này | Chặn ở bước cấu hình hoặc ghi đơn vì hai chặng không nối nhau. |   |
| **TC-14.E** · Phát hiện trùng thứ tự | Hai chặng cùng số 1 | Lưu chặng thứ hai, nếu lưu được thử tạo đơn | Không sử dụng được tuyến có thứ tự trùng. |   |
| **TC-14.F** · Phát hiện khuyết thứ tự | Hai tuyến thử có dãy 2, 3 và 1, 3 | Lần lượt lưu từng tuyến và thử tạo đơn | Chặn cả hai dãy, chỉ chấp nhận thứ tự liên tục từ 1. |   |
| **TC-14.G** · Kiểm tra chiều dài chặng | Tuyến riêng cho từng lượt | Đặt chặng 2 dài 0 rồi −1 km, thử lưu chặng và tạo đơn nếu được | Cả hai lượt đều không phát sinh đơn trên tuyến sai. |   |
| **TC-14.H** · Chặn chặng tự quay lại | Chặng thứ hai B → B | Lưu chặng, nếu lưu được thử tạo đơn | Chặn chặng có hai đầu trùng nhau hoặc từ chối đơn. |   |
| **TC-01.A** · Chọn bậc theo kg | Ngày D−1, tuyến 50 km | Tính riêng cho 99, 99,99, 100, 199,99 và 200 kg | Cước lần lượt 9.900, 9.999, 15.000, 29.999 và 40.000 VND. |   |
| **TC-01.B** · Kiểm tra cận trên theo km | Ngày D, 100 kg, hai tuyến hợp lệ | Tính với 99,99 km và 100 km | 99,99 km có cước 49.995 VND. Đúng 100 km không có giá, chặn lưu. |   |
| **TC-01.C** · Kiểm tra cận cuối bảng giá | Ngày D, 50 km | Thử 1.999,99 và 2.000 kg ở bước lập đơn | Cước lượt đầu 399.998 VND. Lượt hai thiếu giá, không lưu đơn. |   |
| **TC-01.D** · Chặn bậc giá chồng lấn | Bảng giá ngày D | Thêm mã mới [90, 110) kg, [0, 100) km giá 6 tại D, lưu rồi tính lại đơn chuẩn | Từ chối bậc mới, bảng giá cũ còn nguyên, cước vẫn 25.000 VND. |   |
| **TC-02.A** · Chuyển ngày hiệu lực | 100 kg, 50 km | Lưu đơn tại 23:59:59 ngày D−1 và 00:00:00 ngày D, mở lại cả hai | Cước lần lượt 15.000 và 25.000 VND, đơn cũ không bị đổi giá. |   |
| **TC-02.B** · Thiếu giá hiệu lực | Không có giá trước D−1 | Tạo đơn chuẩn ngày D−2, tính cước và thử lưu | Báo không tìm thấy giá, không dùng giá tương lai hoặc lưu cước 0. |   |

### Hóa đơn và quyền

8 ca. Ghi vai trò, mã đơn, số hóa đơn, tổng tiền và báo cáo cùng kỳ. TC-09.A ghi hành vi hiện tại, chính sách thu vẫn chờ ADR-002.

| Mã và mục tiêu | Chuẩn bị | Thao tác | Cần thấy | Thực tế, trạng thái và tệp |
| --- | --- | --- | --- | --- |
| **TC-08.A** · Gộp đơn cùng người gửi | Hai đơn đã giao đủ của S, chưa có hóa đơn | Lập hóa đơn cho S, thêm hai đơn, lưu và mở lại | Một hóa đơn `Unpaid` có hai dòng, cả hai đơn cùng tham chiếu hóa đơn đó. |   |
| **TC-08.B** · Loại đơn chưa đủ điều kiện | Đơn chờ, đang đi, đã trả hoặc đã có hóa đơn | Thêm từng đơn vào hóa đơn mới và lưu riêng | Từ chối từng lượt, không thay đổi liên kết hóa đơn cũ. |   |
| **TC-08.C** · Chặn sai người gửi và trùng dòng | Hai đơn đã giao đủ của hai người gửi khác nhau | Thử ghép hai đơn, sau đó thử thêm một đơn hai lần trên hóa đơn mới | Chặn cả hai lượt, các đơn vẫn chưa liên kết hóa đơn. |   |
| **TC-09.A** · Đối chiếu tiền và thanh toán | Một đơn giao đủ, cước 25.000, khai báo 2.000.000 VND | Lập hóa đơn, in, thanh toán, lập báo cáo theo tuyến | Ghi `Paid` và giờ hoàn tất. Theo mã hiện tại, tổng 2.025.000 VND, cước riêng 25.000 VND. Đối chiếu đúng từng chỉ tiêu. Chính sách thu tiền còn chờ [ADR-002](../docs/decisions/adr_002_invoice_amount_policy.md). |   |
| **TC-09.B** · Tránh đếm trùng theo chặng | Tiếp TC-06.A, kỳ báo cáo chỉ có đơn này | Lập hóa đơn, chạy báo cáo năng suất và doanh thu theo tuyến | Hai lượt vận chuyển, mỗi xe và nhân viên một lượt. Chỉ một đơn tính tiền, cước 25.000 VND. |   |
| **TC-09.C** · Bảo vệ hóa đơn đã thanh toán | Tiếp TC-09.A | Thử sửa danh sách đơn và đánh dấu xóa trong hai lượt | Chặn cả hai, giữ nguyên trạng thái, số tiền, thời điểm và liên kết. |   |
| **TC-10.A** · Giới hạn quyền tài xế | Phiếu đã ghi sổ giao A1, hai tài khoản chỉ có `Driver` | A2 thử nhận đơn của A1, sau đó A1 thử nhận | A2 không thấy phiếu hoặc bị từ chối. A1 nhận được đúng một lần. |   |
| **TC-10.B** · Tài khoản chưa ánh xạ | Tài khoản chỉ có `Driver`, chưa gắn nhân viên | Đăng nhập, tìm phiếu A1 và thử nhận hàng | Không thể nhận thay A1, không có vận đơn mới. Ghi rõ phiếu bị ẩn hay lệnh bị từ chối. |   |

### Vận hành

3 ca. Lưu bảng mẫu đo, log Designer và bảng đối soát trước và sau [phục hồi](../docs/guides/backup_recovery.md) theo từng ca. TC-15.A cần commit chứa bản sửa. Không đưa bản sao dữ liệu vào Git.

| Mã và mục tiêu | Chuẩn bị | Thao tác | Cần thấy | Thực tế, trạng thái và tệp |
| --- | --- | --- | --- | --- |
| **TC-12.A** · Đo chi phí ghi sổ | Lô 10, 100 và 500 đơn riêng, mỗi đơn 1 kg | Đặt lại dữ liệu giữa lượt, ghi sổ 20 lần mỗi cỡ, thu số truy vấn và thời gian | Đủ 60 mẫu hợp lệ, báo cáo số truy vấn, trung vị và phân vị 95 theo cỡ lô. Chưa có ngưỡng tốc độ để kết luận đạt. |   |
| **TC-15.A** · Tái lập từ Git | Commit xác định, môi trường mới, 1C Training 8.3.25.1560 | Thực hiện đủ [sáu bước TC-15](test_plan.md#tc-15), gồm dựng cấu hình, giao thành công, hoàn trả và đối soát | Kiểm tra cấu hình không lỗi, hai đơn riêng có hai lượt giao và một lượt trả, chỉ đơn giao đủ có hóa đơn, bản clone vẫn sạch. |   |
| **TC-16.A** · Khôi phục dữ liệu | Bản thử có đơn chờ, đang đi, đã giao, đã trả và hóa đơn đã trả tiền | Lập bảng đối soát, sao lưu, phục hồi vào infobase trống khác, so sánh trước khi chạy hai luồng thử nhanh | Khớp từng liên kết, số dư, trạng thái xe, tổng tiền và thời điểm trả. Hai luồng đạt, bản nguồn không thay đổi. |   |

### Hai phiên

6 ca. Cả sáu ca đang Blocked. Chỉ chạy khi có hai phiên độc lập cùng infobase. Lưu thời gian bắt đầu và kết thúc của cả hai, số cặp chồng lấn và kết quả đọc lại theo [kế hoạch](test_plan.md). Chạy tuần tự không chứng minh được xử lý tranh chấp.

| Mã và mục tiêu | Chuẩn bị | Thao tác | Cần thấy | Thực tế, trạng thái và tệp |
| --- | --- | --- | --- | --- |
| **TC-11.A** · Hai phiên tranh một xe | Hai phiếu dùng X, khác nhân viên và đơn | Cùng ghi sổ, mở lại cả hai phiếu và trạng thái X | Đúng một phiếu đã ghi sổ, X bận với phiếu đó, phiếu còn lại không chiếm tài nguyên. |   |
| **TC-11.B** · Hai phiên tranh một ca | Hai phiếu cùng A1 sáng D, khác xe và đơn | Cùng ghi sổ, tra lịch A1 và hai xe | Chỉ một phiếu được ghi sổ, chỉ xe trên phiếu đó chuyển sang bận. |   |
| **TC-11.C** · Hai hóa đơn tranh cùng đơn | Một đơn đã giao đủ, chưa có hóa đơn | Hai phiên lập hai hóa đơn mới cho cùng đơn rồi cùng lưu | Chỉ một hóa đơn được lưu. Liên kết từ đơn trỏ đúng hóa đơn đó, không tính tiền hai lần. |   |
| **TC-11.D** · Nhận trùng một đơn | Hai phiên được phép nhận cùng một đơn của phiếu chuẩn | Cùng xác nhận nhận lần đầu rồi đọc lại vận đơn và sổ từ phiên độc lập | Chỉ một lần nhận có hiệu lực, một vận đơn A → B, số dư 1, giờ nhận không bị ghi đè. |   |
| **TC-11.E** · Đối chứng khác ca | Hai phiếu khác đơn, X và Y, cùng A1 ngày D, một sáng và một chiều | Ghi sổ đồng thời rồi đọc lại lịch và xe | Cả hai phiếu thành công, mỗi ca có một phiếu, cả hai xe bận đúng chuyến. |   |
| **TC-11.F** · Sửa tải khi ghi sổ | Phiếu nháp X có 600 + 350 kg. Hai phiên đã mở phiếu và đơn thứ hai | Một phiên ghi sổ, phiên kia lưu 450 kg thay 350 kg. Đọc lại cả đơn và phiếu | Nếu sửa trước, đơn là 450 kg và phiếu 1.050 kg bị từ chối, X rảnh. Nếu ghi sổ trước, giữ 950 kg, X bận và chặn sửa. Không mất cập nhật. |   |
