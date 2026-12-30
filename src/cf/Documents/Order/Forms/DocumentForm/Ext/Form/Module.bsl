&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)

	// Show the derived values for an existing order.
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

// Preview only: the authoritative calculation is repeated in BeforeWrite.
// Complexity: O(S + T) per call (one server round trip).
&AtServer
Procedure UpdateCalculatedFields()

	IsPending = (Object.Status = Enums.OrderStatus.PendingProcessing)
		Or Not ValueIsFilled(Object.Status);

	// Edge case: clearing the route must also clear the previewed fee
	If Not ValueIsFilled(Object.Route) Then
		Distance = 0;
		If IsPending Then
			Object.ShippingFee = 0;
		EndIf;
		Return;
	EndIf;

	Distance = FreightRates.GetRouteDistance(Object.Route);

	// Edge case: only a Pending (editable) order may show a recalculated fee
	If IsPending Then
		Result = FreightRates.CalculateShippingFee(Object.Route, Object.Weight, Object.Date);
		If Result.Success Then
			Object.ShippingFee = Result.Fee;
		Else
			Object.ShippingFee = 0;
			// Explain a zero fee only when the inputs are complete (avoids noise while typing)
			If Object.Weight > 0 Then
				Message(Result.ErrorText);
			EndIf;
		EndIf;
	EndIf;

EndProcedure

// Locks business fields when the order is no longer PendingProcessing.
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
	
	// Status is system-controlled: it changes only through the waybill process
	Items.Status.ReadOnly = True;

EndProcedure

// Keeps derived values and field locks in sync when the form data is re-read
&AtServer
Procedure OnReadAtServer(CurrentObject)

	UpdateCalculatedFields();
	UpdateAvailability();

EndProcedure

// Command: print the Goods Receipt Note of the saved order.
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
