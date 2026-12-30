Procedure BeforeWrite(Cancel, WriteMode, PostingMode)

	If DataExchange.Load Then
		Return;
	EndIf;

	If WriteMode = DocumentWriteMode.UndoPosting Then
		If HasWaybills() Then
			ReportError("Posting cannot be undone: waybills already reference this assignment.", "", Cancel);
		EndIf;
		Return;
	EndIf;

	If Not IsNew() And Ref.Posted Then
		ReportError("A posted assignment is read-only. Undo posting before editing.", "", Cancel);
		Return;
	EndIf;       
	
	If DeletionMark Then
		Return;
	EndIf;

	ValidateAssignment(Cancel, WriteMode = DocumentWriteMode.Posting);

EndProcedure

Procedure ValidateAssignment(Cancel, IsPosting)

	If Not ValueIsFilled(RouteSegment) Then
		ReportError("RouteSegment is required.", "RouteSegment", Cancel);
	ElsIf RouteSegment.DeletionMark Then
		ReportError("The segment is marked for deletion.", "RouteSegment", Cancel);
	EndIf;

	If ValueIsFilled(Shift) And DispatchRules.GetAllowedShifts().Find(Shift) = Undefined Then
		ReportError("Shift is not an allowed value.", "Shift", Cancel);
	EndIf;
	
	Seen = New Map;
	For Each Line In Orders Do
		If Not ValueIsFilled(Line.Order) Then
			ReportError("Row " + Line.LineNumber + ": the order is not selected.", "", Cancel);
			Continue;
		EndIf;
		If Seen[Line.Order] <> Undefined Then
			ReportError("Row " + Line.LineNumber + ": the order is listed more than once.", "", Cancel);
		EndIf;
		Seen[Line.Order] = True;
	EndDo;    
	
	If Not IsPosting Or Cancel Then
		Return;
	EndIf;
	
	If Not ValueIsFilled(DeliveryStaff) Then
		ReportError("DeliveryStaff is required.", "DeliveryStaff", Cancel);
	EndIf;
	If Not ValueIsFilled(Vehicle) Then
		ReportError("Vehicle is required.", "Vehicle", Cancel);
	EndIf;
	If Not ValueIsFilled(Shift) Then
		ReportError("Shift is required.", "Shift", Cancel);
	EndIf;
	If Orders.Count() = 0 Then
		ReportError("At least one order is required.", "", Cancel);
	EndIf;
	If Cancel Then
		Return;
	EndIf;

	TotalWeight = 0;
	For Each Line In Orders Do
		Issue = DispatchRules.GetAssignmentLineIssue(Line.Order, RouteSegment, Ref);
		If Issue <> "" Then
			ReportError("Row " + Line.LineNumber + ": " + Issue, "", Cancel);
		Else
			TotalWeight = TotalWeight + Line.Order.Weight;
		EndIf;
	EndDo;

	If Vehicle.Status <> Enums.VehicleStatus.Active Then
		ReportError("The vehicle is not in status Active.", "Vehicle", Cancel);
	EndIf;
	If DispatchRules.GetVehicleOperationalState(Vehicle) = Enums.VehicleStatus.InTransit Then
		ReportError("The vehicle is already in transit on another assignment.", "Vehicle", Cancel);
	EndIf;

	If Vehicle.LoadCapacity < TotalWeight Then
		ReportError("Planned weight " + TotalWeight + " kg exceeds the vehicle capacity "
			+ Vehicle.LoadCapacity + " kg.", "Vehicle", Cancel);
	EndIf;

	If DispatchRules.IsStaffBusy(DeliveryStaff, Date, Shift, Ref) Then
		ReportError("The staff member already has an assignment in this shift.", "DeliveryStaff", Cancel);
	EndIf;

EndProcedure

Procedure Posting(Cancel, PostingMode)

	DispatchRules.SetVehicleOperationalState(Vehicle, Enums.VehicleStatus.InTransit);

EndProcedure

Procedure UndoPosting(Cancel)

	DispatchRules.SetVehicleOperationalState(Vehicle, Enums.VehicleStatus.Active);

EndProcedure

Function HasWaybills()

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Waybills.Ref AS Ref
	|FROM
	|	Document.WaybillDetail AS Waybills
	|WHERE
	|	Waybills.Assignment = &Assignment
	|	AND Waybills.DeletionMark = FALSE";
	Query.SetParameter("Assignment", Ref);
	Return Not Query.Execute().IsEmpty();

EndFunction

Procedure ReportError(MessageText, FieldName, Cancel)

	Message = New UserMessage;
	Message.Text = MessageText;
	If FieldName <> "" Then
		Message.Field = FieldName;
	EndIf;
	Message.SetData(ThisObject);
	Message.Message();
	Cancel = True;

EndProcedure