// Client-side validation of the pickup window (the server-side check is in the object module)
&AtClient
Procedure ValidatePickupWindow()

	If ValueIsFilled(Object.PickupTimeStart)
		And ValueIsFilled(Object.PickupTimeEnd)
		And Object.PickupTimeEnd <= Object.PickupTimeStart Then
		Message("Giờ kết thúc nhận hàng phải muộn hơn giờ bắt đầu.");
	EndIf;

EndProcedure

// Re-validate whenever the start bound changes
&AtClient
Procedure PickupTimeStartOnChange(Item)
	ValidatePickupWindow();
EndProcedure

// Re-validate whenever the end bound changes
&AtClient
Procedure PickupTimeEndOnChange(Item)
	ValidatePickupWindow();
EndProcedure