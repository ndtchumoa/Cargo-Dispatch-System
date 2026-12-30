// Server-side validation of the pickup window: both bounds required, same day, End later than Start
Procedure BeforeWrite(Cancel)

	// Skip checks during data exchange and for items being marked for deletion
	If DataExchange.Load Or DeletionMark Then
		Return;
	EndIf;

	// Both bounds are mandatory; 00:00 is treated as empty by the platform
	If Not ValueIsFilled(PickupTimeStart) Or Not ValueIsFilled(PickupTimeEnd) Then
		ReportError("Giờ bắt đầu và giờ kết thúc nhận hàng là bắt buộc (không dùng 00:00).", Cancel);
		Return;
	EndIf;

	// The window must lie within a single day
	If PickupTimeEnd <= PickupTimeStart Then
		ReportError("Giờ kết thúc nhận hàng phải muộn hơn giờ bắt đầu.", Cancel);
	EndIf;

EndProcedure

// Helper: emit a user message and cancel the write
Procedure ReportError(ErrorText, Cancel)

	ErrorMessage = New UserMessage;
	ErrorMessage.Text = ErrorText;
	ErrorMessage.Message();
	Cancel = True;

EndProcedure