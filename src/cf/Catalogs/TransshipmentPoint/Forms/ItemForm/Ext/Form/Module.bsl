&AtClient
Procedure ValidatePickupWindow()

	If ValueIsFilled(Object.PickupTimeStart)
		And ValueIsFilled(Object.PickupTimeEnd)
		And Object.PickupTimeEnd <= Object.PickupTimeStart Then
		Message("Giờ kết thúc nhận hàng phải muộn hơn giờ bắt đầu.");
	EndIf;

EndProcedure

&AtClient
Procedure PickupTimeStartOnChange(Item)
	ValidatePickupWindow();
EndProcedure

&AtClient
Procedure PickupTimeEndOnChange(Item)
	ValidatePickupWindow();
EndProcedure