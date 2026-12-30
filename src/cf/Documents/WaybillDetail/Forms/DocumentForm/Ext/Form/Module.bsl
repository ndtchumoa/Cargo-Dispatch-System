// Command handler: confirm pickup of a new or waiting waybill.
// Writes in posting mode only when the server applied the change.
&AtClient
Procedure ConfirmPickup(Command)

	If ConfirmPickupAtServer() Then
		Write(New Structure("WriteMode", DocumentWriteMode.Posting));
	EndIf;

EndProcedure

// Form command: switch the waybill to Returned; the reason in Comment is validated on write.
// Complexity: O(1) time and space.
&AtClient
Procedure MarkReturned(Command)

	Object.Status = PredefinedValue("Enum.OrderStatus.Returned");
	Write();

EndProcedure      

// Hide the return button when the return flow is disabled (constant AllowReturns).
// Complexity: O(1) time and space.
&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)

	Items.FormMarkReturned.Visible = Constants.AllowReturns.Get();

EndProcedure

// Moves a new or waiting waybill to InTransit; pre-fills the assignment when exactly
// one open candidate exists. Returns True when the change was applied.
// Complexity: O(K) queries for K candidate assignments (normally 1).
&AtServer
Function ConfirmPickupAtServer()

	// Edge case: only a new (empty status) or waiting waybill can be confirmed.
	If ValueIsFilled(Object.Status) And Object.Status <> Enums.OrderStatus.PendingProcessing Then
		ShowUserMessage("Only a new or waiting waybill can be confirmed.");
		Return False;
	EndIf;

	// Edge case: the candidate search needs both references.
	If Not ValueIsFilled(Object.Order) Or Not ValueIsFilled(Object.RouteSegment) Then
		ShowUserMessage("Order and RouteSegment are required.");
		Return False;
	EndIf;

	If Not ValueIsFilled(Object.Assignment) Then
		Candidates = DispatchRules.FindCandidateAssignments(Object.Order, Object.RouteSegment);
		// Edge case: zero or several candidates - the user must choose manually.
		If Candidates.Count() <> 1 Then
			ShowUserMessage("Select the assignment manually (" + String(Candidates.Count()) + " candidate(s) found).");
			Return False;
		EndIf;
		Object.Assignment = Candidates[0];
	EndIf;

	Object.Status = Enums.OrderStatus.InTransit;
	Return True;

EndFunction

// Shows a message to the user (server side).
// Complexity: O(1) time and space.
&AtServer
Procedure ShowUserMessage(MessageText)

	UserNotice = New UserMessage;
	UserNotice.Text = MessageText;
	UserNotice.Message();

EndProcedure

// Command handler: confirm delivery of the segment; DeliveryTime is filled on write.
// Complexity: O(1) time and space.
&AtClient
Procedure ConfirmDelivery(Command)

	// Edge case: only a waybill in transit can be delivered.
	If Object.Status <> PredefinedValue("Enum.OrderStatus.InTransit") Then
		ShowMessageBox(Undefined, "Only a waybill in transit can be delivered.");
		Return;
	EndIf;

	Object.Status = PredefinedValue("Enum.OrderStatus.Delivered");
	Write(New Structure("WriteMode", DocumentWriteMode.Posting));

EndProcedure

// Command: print the Goods Receipt Note of the saved order.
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
