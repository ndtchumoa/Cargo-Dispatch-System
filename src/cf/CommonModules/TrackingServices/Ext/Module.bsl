// Single entry point for drivers and dispatchers to move an order through a segment
// (pickup = InTransit, handover = Delivered, incident = Returned).
// Role and ownership are checked with the CALLER's identity BEFORE privileged mode is
// enabled, because IsInRole returns True for every role in privileged mode.
// All state rules stay enforced by WaybillDetail.BeforeWrite.
// Returns "" on success, otherwise the reason. Complexity: O(1) queries.
Function ChangeWaybillStatus(AssignmentRef, OrderRef, NewStatus, Reason = "") Export

	IsManager = IsInRole(Metadata.Roles.Dispatcher) Or IsInRole(Metadata.Roles.Director);
	ActorStaff = SessionParameters.CurrentStaff;

	SetPrivilegedMode(True);

	// Ownership: a driver may handle only his own assignments.
	If Not IsManager Then
		If Not ValueIsFilled(ActorStaff) Or AssignmentRef.DeliveryStaff <> ActorStaff Then
			Return "You can only handle your own assignments.";
		EndIf;
	EndIf;

	If Not AssignmentRef.Posted Then
		Return "The assignment is not posted.";
	EndIf;
	If Not DispatchRules.IsOrderInAssignment(AssignmentRef, OrderRef) Then
		Return "The order is not listed in this assignment.";
	EndIf;

	Segment = AssignmentRef.RouteSegment;
	Waybill = DispatchRules.FindWaybill(OrderRef, Segment);

	Try
		If Waybill = Undefined Then
			// First segment: the pickup itself creates the waybill.
			If NewStatus <> Enums.OrderStatus.InTransit Then
				Return "The goods have not been picked up yet.";
			EndIf;
			WaybillObject = Documents.WaybillDetail.CreateDocument();
			WaybillObject.Date = CurrentSessionDate();
			WaybillObject.Order = OrderRef;
			WaybillObject.RouteSegment = Segment;
		Else
			// Edge case: a started waybill belongs to the assignment that picked it up.
			If Waybill.Status <> Enums.OrderStatus.PendingProcessing
				And Waybill.Assignment <> AssignmentRef Then
				Return "The waybill belongs to a different assignment.";
			EndIf;
			WaybillObject = Waybill.GetObject();
		EndIf;

		WaybillObject.Status = NewStatus;
		If NewStatus = Enums.OrderStatus.InTransit Then
			WaybillObject.Assignment = AssignmentRef;
		EndIf;
		If NewStatus = Enums.OrderStatus.Returned Then
			WaybillObject.Comment = Reason;
		EndIf;

		WaybillObject.Write(DocumentWriteMode.Posting);
	Except
		Return BriefErrorDescription(ErrorInfo());
	EndTry;

	Return "";

EndFunction