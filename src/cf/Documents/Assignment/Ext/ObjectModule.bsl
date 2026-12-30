Procedure BeforeWrite(Cancel, WriteMode, PostingMode)

	If DataExchange.Load Then
		Return;
	EndIf;

	// Undo posting is forbidden once any waybill references this assignment.
	If WriteMode = DocumentWriteMode.UndoPosting Then
		If HasWaybills() Then
			ReportError("Posting cannot be undone: waybills already reference this assignment.", "", Cancel);
		EndIf;
		Return;
	EndIf;

	// A posted assignment is read-only until its posting is undone.
	If Not IsNew() And Ref.Posted Then
		ReportError("A posted assignment is read-only. Undo posting before editing.", "", Cancel);
		Return;
	EndIf;       
	
	// Items marked for deletion are not validated, so an invalid draft can still be deleted
	If DeletionMark Then
		Return;
	EndIf;

	ValidateAssignment(Cancel, WriteMode = DocumentWriteMode.Posting);

EndProcedure

// Rules A1-A10. Checks marked "posting only" run when the document is being posted.
// Complexity: O(N) queries for N lines (each line check is O(1) queries).
Procedure ValidateAssignment(Cancel, IsPosting)

	// A1: the segment is mandatory and must not be deleted.
	If Not ValueIsFilled(RouteSegment) Then
		ReportError("RouteSegment is required.", "RouteSegment", Cancel);
	ElsIf RouteSegment.DeletionMark Then
		ReportError("The segment is marked for deletion.", "RouteSegment", Cancel);
	EndIf;

	// A2: the shift must be one of the allowed labels.
	If ValueIsFilled(Shift) And DispatchRules.GetAllowedShifts().Find(Shift) = Undefined Then
		ReportError("Shift is not an allowed value.", "Shift", Cancel);
	EndIf;
	
	// A3: an order may appear only once in the list; empty rows are rejected.
	// Complexity: O(N) time and O(N) space for N rows.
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
	
	// Drafts are saved with the basic checks only; the rest run when posting.
	If Not IsPosting Or Cancel Then
		Return;
	EndIf;
	
	// A4 (posting only): mandatory fields.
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

	// A5 (posting only): each order must be ready for this segment; accumulate the weight.
	TotalWeight = 0;
	For Each Line In Orders Do
		Issue = DispatchRules.GetAssignmentLineIssue(Line.Order, RouteSegment, Ref);
		If Issue <> "" Then
			ReportError("Row " + Line.LineNumber + ": " + Issue, "", Cancel);
		Else
			TotalWeight = TotalWeight + Line.Order.Weight;
		EndIf;
	EndDo;

	// A6 (posting only): the vehicle must be Active in the catalog and not InTransit now.
	If Vehicle.Status <> Enums.VehicleStatus.Active Then
		ReportError("The vehicle is not in status Active.", "Vehicle", Cancel);
	EndIf;
	If DispatchRules.GetVehicleOperationalState(Vehicle) = Enums.VehicleStatus.InTransit Then
		ReportError("The vehicle is already in transit on another assignment.", "Vehicle", Cancel);
	EndIf;

	// A7 (posting only): the load capacity must cover the planned weight.
	If Vehicle.LoadCapacity < TotalWeight Then
		ReportError("Planned weight " + TotalWeight + " kg exceeds the vehicle capacity "
			+ Vehicle.LoadCapacity + " kg.", "Vehicle", Cancel);
	EndIf;

	// A8 (posting only): the staff member must be free on that day and shift.
	If DispatchRules.IsStaffBusy(DeliveryStaff, Date, Shift, Ref) Then
		ReportError("The staff member already has an assignment in this shift.", "DeliveryStaff", Cancel);
	EndIf;

EndProcedure

// Posting: mark the vehicle InTransit (printing of the Dispatch Order is Phase 4).
Procedure Posting(Cancel, PostingMode)

	DispatchRules.SetVehicleOperationalState(Vehicle, Enums.VehicleStatus.InTransit);

EndProcedure

// Undo posting: the vehicle becomes Active again (no waybill exists, see BeforeWrite).
Procedure UndoPosting(Cancel)

	DispatchRules.SetVehicleOperationalState(Vehicle, Enums.VehicleStatus.Active);

EndProcedure

// True if any live waybill references this assignment.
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