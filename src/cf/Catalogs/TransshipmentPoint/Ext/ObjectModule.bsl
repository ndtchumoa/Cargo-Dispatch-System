Procedure BeforeWrite(Cancel)

	If DataExchange.Load Or DeletionMark Then
		Return;
	EndIf;

	If Not ValueIsFilled(PickupTimeStart) Or Not ValueIsFilled(PickupTimeEnd) Then
		ReportError("Giờ bắt đầu và giờ kết thúc nhận hàng là bắt buộc (không dùng 00:00).", Cancel);
		Return;
	EndIf;

	If PickupTimeEnd <= PickupTimeStart Then
		ReportError("Giờ kết thúc nhận hàng phải muộn hơn giờ bắt đầu.", Cancel);
	EndIf;

EndProcedure

Procedure ReportError(ErrorText, Cancel)

	ErrorMessage = New UserMessage;
	ErrorMessage.Text = ErrorText;
	ErrorMessage.Message();
	Cancel = True;

EndProcedure