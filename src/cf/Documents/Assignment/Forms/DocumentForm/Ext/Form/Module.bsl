// Command: release the vehicle manually (does not write the read-only document).
&AtClient
Procedure ReleaseVehicle(Command)

	ShowMessageBox(, ReleaseVehicleAtServer());

EndProcedure

&AtServer
Function ReleaseVehicleAtServer()

	If Object.Ref.IsEmpty() Then
		Return "Save and post the assignment first.";
	EndIf;

	Issue = DispatchRules.ReleaseVehicleManually(Object.Ref);
	Return ?(Issue = "", "The vehicle has been released.", Issue);

EndFunction

// Command: print the Goods Receipt Note of the saved order. 
&AtClient
Procedure PrintDispatchOrder(Command)

    If Object.Ref.IsEmpty() Or Modified Then
        ShowMessageBox(, "Save the assignment before printing.");
        Return;
    EndIf;

    If Not Object.Posted Then
        ShowMessageBox(, "Post the assignment before printing.");
        Return;
    EndIf;

    PrintForm = PrintDispatchOrderAtServer(Object.Ref);
    PrintForm.Show("Dispatch Order " + Object.Number);

EndProcedure

&AtServer
Function PrintDispatchOrderAtServer(AssignmentRef)

    Return PrintForms.GenerateDispatchOrder(AssignmentRef);

EndFunction

&AtClient
Procedure ConfirmPickups(Command)
	ChangeSelectedOrders(PredefinedValue("Enum.OrderStatus.InTransit"), "");
EndProcedure

&AtClient
Procedure MarkDelivered(Command)
	ChangeSelectedOrders(PredefinedValue("Enum.OrderStatus.Delivered"), "");
EndProcedure

// The return reason is mandatory (checked again by WaybillDetail.BeforeWrite).
&AtClient
Procedure ReportReturn(Command)

	ShowInputString(New NotifyDescription("ReportReturnEnd", ThisObject), "",
		"Reason for return", 200, True);

EndProcedure

&AtClient
Procedure ReportReturnEnd(Reason, AdditionalParameters) Export

	If Not IsBlankString(Reason) Then
		ChangeSelectedOrders(PredefinedValue("Enum.OrderStatus.Returned"), Reason);
	EndIf;

EndProcedure

// Applies the status to every selected row; each order is handled independently.
// Complexity: O(K) server calls' worth of work for K selected rows.
&AtClient
Procedure ChangeSelectedOrders(NewStatus, Reason)

	If Object.Ref.IsEmpty() Or Not Object.Posted Then
		ShowMessageBox(, "Only a posted assignment can be handled.");
		Return;
	EndIf;

	Selected = New Array;
	For Each RowID In Items.Orders.SelectedRows Do
		Selected.Add(Object.Orders.FindByID(RowID).Order);
	EndDo;
	If Selected.Count() = 0 Then
		ShowMessageBox(, "Select at least one order row.");
		Return;
	EndIf;

	Problems = ChangeOrdersAtServer(Object.Ref, Selected, NewStatus, Reason);
	If Problems.Count() > 0 Then
		ShowMessageBox(, StrConcat(Problems, Chars.LF));
	Else
		ShowMessageBox(, "Done.");
	EndIf;

EndProcedure

&AtServer
Function ChangeOrdersAtServer(AssignmentRef, Orders, NewStatus, Reason)

	Problems = New Array;
	For Each OrderRef In Orders Do
		Issue = TrackingServices.ChangeWaybillStatus(AssignmentRef, OrderRef, NewStatus, Reason);
		If Issue <> "" Then
			Problems.Add(String(OrderRef) + ": " + Issue);
		EndIf;
	EndDo;
	Return Problems;

EndFunction