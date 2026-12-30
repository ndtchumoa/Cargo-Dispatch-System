&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)

	UpdateCalculatedFields();
	UpdateAvailability();

EndProcedure

&AtServer
Procedure AfterWriteAtServer(CurrentObject, WriteParameters)

	UpdateAvailability();

EndProcedure

&AtClient
Procedure RouteOnChange(Item)  
	
	UpdateCalculatedFields();
	
EndProcedure

&AtClient
Procedure WeightOnChange(Item) 
	
	UpdateCalculatedFields();
	
EndProcedure

&AtClient
Procedure DateOnChange(Item)  
	
	UpdateCalculatedFields();
	
EndProcedure

&AtServer
Procedure UpdateCalculatedFields()

	IsPending = (Object.Status = Enums.OrderStatus.PendingProcessing)
		Or Not ValueIsFilled(Object.Status);

	If Not ValueIsFilled(Object.Route) Then
		Distance = 0;
		If IsPending Then
			Object.ShippingFee = 0;
		EndIf;
		Return;
	EndIf;

	Distance = FreightRates.GetRouteDistance(Object.Route);

	If IsPending Then
		Result = FreightRates.CalculateShippingFee(Object.Route, Object.Weight, Object.Date);
		If Result.Success Then
			Object.ShippingFee = Result.Fee;
		Else
			Object.ShippingFee = 0;
			If Object.Weight > 0 Then
				Message(Result.ErrorText);
			EndIf;
		EndIf;
	EndIf;

EndProcedure

&AtServer
Procedure UpdateAvailability()

	IsPending = (Object.Status = Enums.OrderStatus.PendingProcessing)
		Or Not ValueIsFilled(Object.Status);

	Items.Date.ReadOnly = Not IsPending;
	Items.Sender.ReadOnly = Not IsPending;
	Items.Recipient.ReadOnly = Not IsPending;
	Items.Route.ReadOnly = Not IsPending;
	Items.Weight.ReadOnly = Not IsPending;
	Items.DeclaredValue.ReadOnly = Not IsPending;    
	
	Items.Status.ReadOnly = True;

EndProcedure

&AtServer
Procedure OnReadAtServer(CurrentObject)

	UpdateCalculatedFields();
	UpdateAvailability();

EndProcedure

&AtClient
Procedure PrintGoodsReceipt(Command)

    If Object.Ref.IsEmpty() Or Modified Then
        ShowMessageBox(, "Save the order before printing.");
        Return;
    EndIf;

    PrintForm = PrintGoodsReceiptAtServer(Object.Ref);
    PrintForm.Show("Goods Receipt Note " + Object.Number);

EndProcedure

&AtServer
Function PrintGoodsReceiptAtServer(OrderRef)

    Return PrintForms.GenerateGoodsReceiptNote(OrderRef);

EndFunction
