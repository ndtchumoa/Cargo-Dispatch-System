&AtClient
Procedure ConfirmPickup(Command)

	If ConfirmPickupAtServer() Then
		Write(New Structure("WriteMode", DocumentWriteMode.Posting));
	EndIf;

EndProcedure

&AtClient
Procedure MarkReturned(Command)

	Object.Status = PredefinedValue("Enum.OrderStatus.Returned");
	Write();

EndProcedure      

&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)

	Items.FormMarkReturned.Visible = Constants.AllowReturns.Get();

EndProcedure

&AtServer
Function ConfirmPickupAtServer()

	If ValueIsFilled(Object.Status) And Object.Status <> Enums.OrderStatus.PendingProcessing Then
		ShowUserMessage("Only a new or waiting waybill can be confirmed.");
		Return False;
	EndIf;

	If Not ValueIsFilled(Object.Order) Or Not ValueIsFilled(Object.RouteSegment) Then
		ShowUserMessage("Order and RouteSegment are required.");
		Return False;
	EndIf;

	If Not ValueIsFilled(Object.Assignment) Then
		Candidates = DispatchRules.FindCandidateAssignments(Object.Order, Object.RouteSegment);
		If Candidates.Count() <> 1 Then
			ShowUserMessage("Select the assignment manually (" + String(Candidates.Count()) + " candidate(s) found).");
			Return False;
		EndIf;
		Object.Assignment = Candidates[0];
	EndIf;

	Object.Status = Enums.OrderStatus.InTransit;
	Return True;

EndFunction

&AtServer
Procedure ShowUserMessage(MessageText)

	UserNotice = New UserMessage;
	UserNotice.Text = MessageText;
	UserNotice.Message();

EndProcedure

&AtClient
Procedure ConfirmDelivery(Command)

	If Object.Status <> PredefinedValue("Enum.OrderStatus.InTransit") Then
		ShowMessageBox(Undefined, "Only a waybill in transit can be delivered.");
		Return;
	EndIf;

	Object.Status = PredefinedValue("Enum.OrderStatus.Delivered");
	Write(New Structure("WriteMode", DocumentWriteMode.Posting));

EndProcedure

&AtClient
Procedure PrintDeliveryConfirmation(Command)

    If Object.Ref.IsEmpty() Or Modified Then
        ShowMessageBox(, "Save the waybill before printing.");
        Return;
    EndIf;

    PrintForm = PrintDeliveryConfirmationAtServer(Object.Ref);
    PrintForm.Show("Delivery Confirmation Note " + Object.Number);

EndProcedure

&AtServer
Function PrintDeliveryConfirmationAtServer(WaybillRef)

    Return PrintForms.GenerateDeliveryConfirmationNote(WaybillRef);

EndFunction
