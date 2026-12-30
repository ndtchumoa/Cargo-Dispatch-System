// Returns valid shift keys; Assignment.Shift is validated against this list.
// The working hours are presentation only (see the choice list on the form).
// Complexity: O(1) time and space.
Function GetAllowedShifts() Export

	Shifts = New Array;
	Shifts.Add("MorningShift");
	Shifts.Add("AfternoonShift");
	Return Shifts;

EndFunction

// Returns the adjacent segment of the same route (Offset = -1 previous, +1 next),
// or Undefined when there is none.
// Complexity: O(log S) with an index on (Owner, SequenceNumber), O(S) otherwise.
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

// Returns the live waybill of (Order, Segment), or Undefined.
// Complexity: O(1) with an index on (Order, RouteSegment).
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

// Returns the status of the live waybill of (Order, Segment), or Undefined.
Function GetWaybillStatus(OrderRef, Segment) Export

	Waybill = FindWaybill(OrderRef, Segment);
	If Waybill = Undefined Then
		Return Undefined;
	EndIf;

	Return Waybill.Status;

EndFunction

// Checks whether the order may enter the given segment (route match and sequence).
// Returns an empty string when valid, otherwise the reason.
// Complexity: O(1) queries.
Function GetSequenceIssue(OrderRef, Segment) Export

	// Rule: the segment must belong to the order's route.
	If OrderRef.Route <> Segment.Owner Then
		Return "The segment does not belong to the route of the order.";
	EndIf;

	PreviousSegment = FindAdjacentSegment(Segment, -1);
	If PreviousSegment = Undefined Then
		// First segment: the order must not have started yet.
		If OrderRef.Status <> Enums.OrderStatus.PendingProcessing Then
			Return "The first segment can only start for an order in status PendingProcessing.";
		EndIf;
	ElsIf GetWaybillStatus(OrderRef, PreviousSegment) <> Enums.OrderStatus.Delivered Then
		// Later segments: the previous segment must be delivered first.
		Return "The previous segment has not been delivered yet.";
	EndIf;

	Return "";

EndFunction

// Full check of one Assignment line. Returns "" when valid, otherwise the reason.
Function GetAssignmentLineIssue(OrderRef, Segment, ExcludeAssignment) Export

	If OrderRef.DeletionMark Then
		Return "The order is marked for deletion.";
	EndIf;

	Issue = GetSequenceIssue(OrderRef, Segment);
	If Issue <> "" Then
		Return Issue;
	EndIf;

	// A waiting waybill is allowed; any other state means the segment was already handled.
	CurrentStatus = GetWaybillStatus(OrderRef, Segment);
	If CurrentStatus <> Undefined And CurrentStatus <> Enums.OrderStatus.PendingProcessing Then
		Return "The order has already been handled on this segment.";
	EndIf;

	If IsOrderAssigned(OrderRef, Segment, ExcludeAssignment) Then
		Return "The order is already in another posted assignment for this segment.";
	EndIf;

	Return "";

EndFunction

// Returns True if the staff member already has a posted assignment on the same day and shift.
// Complexity: O(1) with an index on (DeliveryStaff, Date).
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

// An assignment is open while it holds its vehicle: posted, the vehicle is InTransit,
// and no newer posted assignment exists for that vehicle. Closed assignments (completed
// or released manually) no longer block the orders they never picked up.
// Complexity: O(1) queries.
Function IsAssignmentOpen(AssignmentRef) Export

	If Not AssignmentRef.Posted Then
		Return False;
	EndIf;

	Return GetVehicleOperationalState(AssignmentRef.Vehicle) = Enums.VehicleStatus.InTransit
		And Not HasNewerAssignment(AssignmentRef);

EndFunction

// Returns True if the order is listed in the assignment.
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

// Returns True if the order belongs to another OPEN assignment for the segment.
// Complexity: O(K) queries for K posted assignments listing the order (normally <= 2).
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

// True if the order is listed in any OPEN assignment (used to block deletion).
// Complexity: O(K) queries.
Function IsOrderInPostedAssignment(OrderRef) Export

	// System consistency check/update: must not depend on the caller's object rights.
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

// Returns the OPEN posted assignments for the segment that list the order.
// Used to pre-fill the pickup confirmation.
// Complexity: O(K) queries.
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

// Reads the current operational state of the vehicle (empty ref if never written).
Function GetVehicleOperationalState(Vehicle) Export

	Record = InformationRegisters.VehicleOperationalStatus.Get(New Structure("Vehicle", Vehicle));
	Return Record.State;

EndFunction

// True if another posted assignment of the same vehicle is later in the document sequence.
// Ties on Date are resolved by PointInTime (date, then reference), so two assignments
// with the same Date are never both treated as "newer" than each other.
// Complexity: O(1) query.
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

// Manual release for an assignment whose remaining orders will never be picked up.
// Allowed only when a waybill exists, none is InTransit, and no newer assignment
// holds the vehicle. Returns "" on success, otherwise the reason.
// Complexity: O(1) queries.
Function ReleaseVehicleManually(AssignmentRef) Export

	If Not AssignmentRef.Posted Then
		Return "Only a posted assignment can release its vehicle.";
	EndIf;
	If HasNewerAssignment(AssignmentRef) Then
		Return "A newer assignment exists for this vehicle.";
	EndIf;

	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(*) AS WaybillCount,
	|	ISNULL(SUM(CASE WHEN Waybills.Status = &InTransit THEN 1 ELSE 0 END), 0) AS InTransitCount
	|FROM
	|	Document.WaybillDetail AS Waybills
	|WHERE
	|	Waybills.Assignment = &Assignment
	|	AND Waybills.Posted = TRUE
	|	AND Waybills.DeletionMark = FALSE";
	Query.SetParameter("Assignment", AssignmentRef);
	Query.SetParameter("InTransit", Enums.OrderStatus.InTransit);

	Selection = Query.Execute().Select();
	Selection.Next();

	// Edge case: without any waybill the correct action is to undo the posting.
	If Selection.WaybillCount = 0 Then
		Return "No waybill exists: undo the posting of the assignment instead.";
	EndIf;
	If Selection.InTransitCount > 0 Then
		Return "Some goods are still in transit on this assignment.";
	EndIf;

	SetVehicleOperationalState(AssignmentRef.Vehicle, Enums.VehicleStatus.Active);
	Return "";

EndFunction

// Writes the current operational state of the vehicle (replaces the previous record).
Procedure SetVehicleOperationalState(Vehicle, State) Export

	// System consistency check/update: must not depend on the caller's object rights.
	SetPrivilegedMode(True);

	RecordSet = InformationRegisters.VehicleOperationalStatus.CreateRecordSet();
	RecordSet.Filter.Vehicle.Set(Vehicle);

	Record = RecordSet.Add();
	Record.Vehicle = Vehicle;
	Record.State = State;

	RecordSet.Write();

EndProcedure

// Releases the vehicle when every order listed in the assignment has a terminal waybill.
// Complexity: O(1) queries (two aggregates).
Procedure ReleaseVehicleIfAssignmentComplete(AssignmentRef) Export

	If Not ValueIsFilled(AssignmentRef) Then
		Return;
	EndIf;       
	
	// The vehicle may already belong to a newer assignment; never free it from here.
	If HasNewerAssignment(AssignmentRef) Then
		Return;
	EndIf;

	TerminalStatuses = New Array;
	TerminalStatuses.Add(Enums.OrderStatus.Delivered);
	TerminalStatuses.Add(Enums.OrderStatus.Returned);

	// Two statements in one batch: planned orders, then orders with a terminal waybill
	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(DISTINCT Lines.Order) AS Total
	|FROM
	|	Document.Assignment.Orders AS Lines
	|WHERE
	|	Lines.Ref = &Assignment
	|;
	|SELECT
	|	COUNT(DISTINCT Waybills.Order) AS Completed
	|FROM
	|	Document.WaybillDetail AS Waybills
	|WHERE
	|	Waybills.Assignment = &Assignment
	|	AND Waybills.Posted = TRUE
	|	AND Waybills.Status IN (&TerminalStatuses)";	
	Query.SetParameter("Assignment", AssignmentRef);
	Query.SetParameter("TerminalStatuses", TerminalStatuses);

	Results = Query.ExecuteBatch();
	Total = Results[0].Unload()[0].Total;
	Completed = Results[1].Unload()[0].Completed;

	// Edge case: an assignment without lines never releases automatically.
	If Total > 0 And Total = Completed Then
		SetVehicleOperationalState(AssignmentRef.Vehicle, Enums.VehicleStatus.Active);
	EndIf;

EndProcedure

// Returns the working-hours text of a shift key for printing; the key itself if unknown.
// Complexity: O(1).
Function GetShiftPresentation(Shift) Export

	If Shift = "MorningShift" Then
		Return "06:00-12:00";
	ElsIf Shift = "AfternoonShift" Then
		Return "12:00-18:00";
	EndIf;

	Return String(Shift);

EndFunction
