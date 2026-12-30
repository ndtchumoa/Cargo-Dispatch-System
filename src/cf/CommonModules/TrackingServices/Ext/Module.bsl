// Posts a pickup, delivery or return. Returns an empty string on success or a refusal reason.
Function ChangeWaybillStatus(AssignmentRef, OrderRef, NewStatus, Reason = "") Export

	// Privileged mode makes every role check succeed. Capture the caller roles first.
	IsManager = IsInRole(Metadata.Roles.Dispatcher) Or IsInRole(Metadata.Roles.Director);
	If Not IsManager And Not IsInRole(Metadata.Roles.Driver) Then
		Return "Only drivers, dispatchers and directors can update waybills.";
	EndIf;

	SetPrivilegedMode(True);

	If Not IsManager Then
		ActorStaff = SessionParameters.CurrentStaff;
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
			If NewStatus <> Enums.OrderStatus.InTransit Then
				Return "The goods have not been picked up yet.";
			EndIf;
			WaybillObject = Documents.WaybillDetail.CreateDocument();
			WaybillObject.Date = CurrentSessionDate();
			WaybillObject.Order = OrderRef;
			WaybillObject.RouteSegment = Segment;
		Else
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