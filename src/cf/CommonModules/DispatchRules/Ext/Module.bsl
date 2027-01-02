// Returns shift keys used for assignment validation, independent of display hours.
Function GetAllowedShifts() Export

	Shifts = New Array;
	Shifts.Add("MorningShift");
	Shifts.Add("AfternoonShift");
	Return Shifts;

EndFunction

// Use -1 for the previous segment or 1 for the next. Returns Undefined at a route boundary.
Function FindAdjacentSegment(Segment, Offset) Export

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Adjacent.Ref AS Ref
	|FROM
	|	Catalog.RouteSegment AS Adjacent
	|WHERE
	|	Adjacent.Owner = &Owner
	|	AND Adjacent.SequenceNumber = &SequenceNumber
	|	AND Adjacent.DeletionMark = FALSE";
	Query.SetParameter("Owner", Segment.Owner);
	Query.SetParameter("SequenceNumber", Segment.SequenceNumber + Offset);

	Selection = Query.Execute().Select();
	If Selection.Next() Then
		Return Selection.Ref;
	EndIf;

	Return Undefined;

EndFunction

// Returns the live waybill for the order and segment, or Undefined.
Function FindWaybill(OrderRef, Segment) Export

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Waybills.Ref AS Ref
	|FROM
	|	Document.WaybillDetail AS Waybills
	|WHERE
	|	Waybills.Order = &Order
	|	AND Waybills.RouteSegment = &Segment
	|	AND Waybills.DeletionMark = FALSE";
	Query.SetParameter("Order", OrderRef);
	Query.SetParameter("Segment", Segment);

	Selection = Query.Execute().Select();
	If Selection.Next() Then
		Return Selection.Ref;
	EndIf;

	Return Undefined;

EndFunction

// Returns Undefined when the segment has no live waybill for this order.
Function GetWaybillStatus(OrderRef, Segment) Export

	Waybill = FindWaybill(OrderRef, Segment);
	If Waybill = Undefined Then
		Return Undefined;
	EndIf;

	Return Waybill.Status;

EndFunction

// Returns the reason a segment cannot start, or an empty string if it can.
Function GetSequenceIssue(OrderRef, Segment) Export

	If OrderRef.Route <> Segment.Owner Then
		Return "The segment does not belong to the route of the order.";
	EndIf;

	PreviousSegment = FindAdjacentSegment(Segment, -1);
	If PreviousSegment = Undefined Then
		If OrderRef.Status <> Enums.OrderStatus.PendingProcessing Then
			Return "The first segment can only start for an order in status PendingProcessing.";
		EndIf;
	ElsIf GetWaybillStatus(OrderRef, PreviousSegment) <> Enums.OrderStatus.Delivered Then
		Return "The previous segment has not been delivered yet.";
	EndIf;

	Return "";

EndFunction

// Returns a blocking reason or an empty string, excluding the assignment being edited.
Function GetAssignmentLineIssue(OrderRef, Segment, ExcludeAssignment) Export

	If OrderRef.DeletionMark Then
		Return "The order is marked for deletion.";
	EndIf;

	Issue = GetSequenceIssue(OrderRef, Segment);
	If Issue <> "" Then
		Return Issue;
	EndIf;

	CurrentStatus = GetWaybillStatus(OrderRef, Segment);
	If CurrentStatus <> Undefined And CurrentStatus <> Enums.OrderStatus.PendingProcessing Then
		Return "The order has already been handled on this segment.";
	EndIf;

	If IsOrderAssigned(OrderRef, Segment, ExcludeAssignment) Then
		Return "The order is already in another posted assignment for this segment.";
	EndIf;

	Return "";

EndFunction

// Checks posted assignments on the same calendar day and shift, except the current assignment.
Function IsStaffBusy(Staff, WorkDate, Shift, ExcludeAssignment) Export

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Assignments.Ref AS Ref
	|FROM
	|	Document.Assignment AS Assignments
	|WHERE
	|	Assignments.Posted = TRUE
	|	AND Assignments.DeliveryStaff = &Staff
	|	AND Assignments.Shift = &Shift
	|	AND Assignments.Date BETWEEN &DayStart AND &DayEnd
	|	AND Assignments.Ref <> &Exclude";
	Query.SetParameter("Staff", Staff);
	Query.SetParameter("Shift", Shift);
	Query.SetParameter("DayStart", BegOfDay(WorkDate));
	Query.SetParameter("DayEnd", EndOfDay(WorkDate));
	Query.SetParameter("Exclude", ExcludeAssignment);

	Return Not Query.Execute().IsEmpty();

EndFunction

// Checks whether a posted assignment still holds its vehicle.
Function IsAssignmentOpen(AssignmentRef) Export

	If Not AssignmentRef.Posted Then
		Return False;
	EndIf;

	Return GetVehicleOperationalState(AssignmentRef.Vehicle) = Enums.VehicleStatus.InTransit
		And Not HasNewerAssignment(AssignmentRef);

EndFunction

// Checks order membership without validating posting status.
Function IsOrderInAssignment(AssignmentRef, OrderRef) Export

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Lines.Ref AS Ref
	|FROM
	|	Document.Assignment.Orders AS Lines
	|WHERE
	|	Lines.Ref = &Assignment
	|	AND Lines.Order = &Order";
	Query.SetParameter("Assignment", AssignmentRef);
	Query.SetParameter("Order", OrderRef);

	Return Not Query.Execute().IsEmpty();

EndFunction

// Checks for another open assignment on this segment.
Function IsOrderAssigned(OrderRef, Segment, ExcludeAssignment) Export

	Query = New Query;
	Query.Text =
	"SELECT DISTINCT
	|	Lines.Ref AS Ref
	|FROM
	|	Document.Assignment.Orders AS Lines
	|WHERE
	|	Lines.Order = &Order
	|	AND Lines.Ref.RouteSegment = &Segment
	|	AND Lines.Ref.Posted = TRUE
	|	AND Lines.Ref <> &Exclude";
	Query.SetParameter("Order", OrderRef);
	Query.SetParameter("Segment", Segment);
	Query.SetParameter("Exclude", ExcludeAssignment);

	For Each Candidate In Query.Execute().Unload().UnloadColumn("Ref") Do
		If IsAssignmentOpen(Candidate) Then
			Return True;
		EndIf;
	EndDo;

	Return False;

EndFunction

// Checks whether an open assignment still prevents order deletion.
Function IsOrderInPostedAssignment(OrderRef) Export

	SetPrivilegedMode(True);

	Query = New Query;
	Query.Text =
	"SELECT DISTINCT
	|	Lines.Ref AS Ref
	|FROM
	|	Document.Assignment.Orders AS Lines
	|WHERE
	|	Lines.Order = &Order
	|	AND Lines.Ref.Posted = TRUE";
	Query.SetParameter("Order", OrderRef);

	For Each Candidate In Query.Execute().Unload().UnloadColumn("Ref") Do
		If IsAssignmentOpen(Candidate) Then
			Return True;
		EndIf;
	EndDo;

	Return False;

EndFunction

// Returns open assignments that can be selected for pickup on this segment.
Function FindCandidateAssignments(OrderRef, Segment) Export

	Query = New Query;
	Query.Text =
	"SELECT DISTINCT
	|	Lines.Ref AS Ref
	|FROM
	|	Document.Assignment.Orders AS Lines
	|WHERE
	|	Lines.Order = &Order
	|	AND Lines.Ref.RouteSegment = &Segment
	|	AND Lines.Ref.Posted = TRUE";
	Query.SetParameter("Order", OrderRef);
	Query.SetParameter("Segment", Segment);

	Result = New Array;
	For Each Candidate In Query.Execute().Unload().UnloadColumn("Ref") Do
		If IsAssignmentOpen(Candidate) Then
			Result.Add(Candidate);
		EndIf;
	EndDo;

	Return Result;

EndFunction

// Returns an empty reference if no operational state has been recorded.
Function GetVehicleOperationalState(Vehicle) Export

	Record = InformationRegisters.VehicleOperationalStatus.Get(New Structure("Vehicle", Vehicle));
	Return Record.State;

EndFunction

// Compares posted assignments for the same vehicle by point in time to break date ties.
Function HasNewerAssignment(AssignmentRef) Export

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Assignments.Ref AS Ref
	|FROM
	|	Document.Assignment AS Assignments
	|WHERE
	|	Assignments.Posted = TRUE
	|	AND Assignments.Vehicle = &Vehicle
	|	AND Assignments.Ref <> &Ref
	|	AND Assignments.PointInTime > &PointInTime";
	Query.SetParameter("Vehicle", AssignmentRef.Vehicle);
	Query.SetParameter("Ref", AssignmentRef);
	Query.SetParameter("PointInTime", New PointInTime(AssignmentRef.Date, AssignmentRef));

	Return Not Query.Execute().IsEmpty();

EndFunction

// The form calls this outside the waybill posting transaction.
Function ReleaseVehicleManually(AssignmentRef) Export

	BeginTransaction();
	Try
		Issue = TryReleaseVehicle(AssignmentRef);
		CommitTransaction();
	Except
		RollbackTransaction();
		Raise;
	EndTry;
	Return Issue;

EndFunction

// Writes the operational register without changing the vehicle catalog.
Procedure SetVehicleOperationalState(Vehicle, State) Export

	SetPrivilegedMode(True);

	RecordSet = InformationRegisters.VehicleOperationalStatus.CreateRecordSet();
	RecordSet.Filter.Vehicle.Set(Vehicle);

	Record = RecordSet.Add();
	Record.Vehicle = Vehicle;
	Record.State = State;

	RecordSet.Write();

EndProcedure

// Releases the vehicle only when this assignment has finished and no newer one holds it.
Procedure ReleaseVehicleIfAssignmentComplete(AssignmentRef) Export

	If Not ValueIsFilled(AssignmentRef) Then
		Return;
	EndIf;       
	
	Issue = TryReleaseVehicle(AssignmentRef);

EndProcedure

// A missing pickup is unfinished work, even if no waybill remains in transit.
Function TryReleaseVehicle(AssignmentRef)

	Locks = New DataLock;
	StateLock = Locks.Add("InformationRegister.VehicleOperationalStatus");
	StateLock.SetValue("Vehicle", AssignmentRef.Vehicle);
	StateLock.Mode = DataLockMode.Exclusive;
	Locks.Lock();

	If Not IsAssignmentOpen(AssignmentRef) Then
		Return "This assignment no longer holds the vehicle.";
	EndIf;

	TerminalStatuses = New Array;
	TerminalStatuses.Add(Enums.OrderStatus.Delivered);
	TerminalStatuses.Add(Enums.OrderStatus.Returned);

	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(Lines.Order) AS Total,
	|	COUNT(Waybills.Ref) AS Completed
	|FROM
	|	Document.Assignment.Orders AS Lines
	|		LEFT JOIN Document.WaybillDetail AS Waybills
	|		ON Waybills.Assignment = Lines.Ref
	|			AND Waybills.Order = Lines.Order
	|			AND Waybills.RouteSegment = Lines.Ref.RouteSegment
	|			AND Waybills.Posted = TRUE
	|			AND Waybills.DeletionMark = FALSE
	|			AND Waybills.Status IN (&TerminalStatuses)
	|WHERE
	|	Lines.Ref = &Assignment";
	Query.SetParameter("Assignment", AssignmentRef);
	Query.SetParameter("TerminalStatuses", TerminalStatuses);

	Selection = Query.Execute().Select();
	Selection.Next();
	If Selection.Total = 0 Or Selection.Total <> Selection.Completed Then
		Return "Every order must be delivered or returned before releasing the vehicle.";
	EndIf;

	SetVehicleOperationalState(AssignmentRef.Vehicle, Enums.VehicleStatus.Active);
	Return "";

EndFunction

// Returns display hours for a shift key, falling back to the key itself.
Function GetShiftPresentation(Shift) Export

	If Shift = "MorningShift" Then
		Return "06:00-12:00";
	ElsIf Shift = "AfternoonShift" Then
		Return "12:00-18:00";
	EndIf;

	Return String(Shift);

EndFunction
