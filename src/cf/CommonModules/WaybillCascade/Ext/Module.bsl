// Event subscription handler: Document.WaybillDetail, OnWrite.
// Runs inside the write transaction, so a Raise rolls back the waybill as well.
// Measured (T-D0): inside OnWrite the written document is already visible to queries
// (Posted = True, new Status), so the Posted-based queries below are valid.
// BeforeWrite forces posting mode and rejects inconsistent statuses.
// Complexity: O(1) queries per call; no recursion (the auto-created waybill is Pending).
Procedure OnWaybillDetailWrite(Source, Cancel) Export

	// Skip data exchange loading.
	If Source.DataExchange.Load Then
		Return;
	EndIf;
	
	// System consistency check/update: must not depend on the caller's object rights.
	SetPrivilegedMode(True);

	If Source.Status = Enums.OrderStatus.InTransit Then
		// The first pickup moves the order to InTransit (idempotent for later segments).
		SetOrderStatus(Source.Order, Enums.OrderStatus.InTransit);

	ElsIf Source.Status = Enums.OrderStatus.Delivered Then
		HandleDelivered(Source);
		DispatchRules.ReleaseVehicleIfAssignmentComplete(Source.Assignment);

	ElsIf Source.Status = Enums.OrderStatus.Returned Then
		SetOrderStatus(Source.Order, Enums.OrderStatus.Returned);
		// Dispatching is informed through the event log and the Returned filter of the order list.
		WriteLogEvent("Shipment.OrderReturned", EventLogLevel.Warning,
			Metadata.Documents.Order, Source.Order, "Order returned: " + Source.Comment);
		DispatchRules.ReleaseVehicleIfAssignmentComplete(Source.Assignment);
	EndIf;

EndProcedure      

// Delivery of a segment: create the waiting waybill of the next segment, or close the order.
// Complexity: O(1) queries when a next segment exists; O(S + W) for the closing check
// (S segments, W waybills of the order).
Procedure HandleDelivered(Waybill)
	NextSegment = DispatchRules.FindAdjacentSegment(Waybill.RouteSegment, 1);

	If NextSegment <> Undefined Then
		CreateWaitingWaybill(Waybill.Order, NextSegment);
	ElsIf OrderRules.AreAllSegmentsDelivered(Waybill.Order) Then
		SetOrderStatus(Waybill.Order, Enums.OrderStatus.Delivered);
	EndIf;

EndProcedure

// Creates the waiting waybill for the next segment (idempotent: skips if it already exists).
// Complexity: O(1) queries and one document write; O(1) space.
Procedure CreateWaitingWaybill(OrderRef, Segment)
	
	If DispatchRules.FindWaybill(OrderRef, Segment) <> Undefined Then
		Return;
	EndIf;

	NewWaybill = Documents.WaybillDetail.CreateDocument();
	NewWaybill.Date = CurrentSessionDate();
	NewWaybill.Order = OrderRef;
	NewWaybill.RouteSegment = Segment;
	NewWaybill.Status = Enums.OrderStatus.PendingProcessing;
	NewWaybill.Write(DocumentWriteMode.Posting);

EndProcedure                      

// Changes the order status through the same state machine as the user (idempotent).
// Complexity: O(1) time and space (one read, at most one object write).
Procedure SetOrderStatus(OrderRef, NewStatus)
	CurrentStatus = OrderRef.Status;
	If CurrentStatus = NewStatus Then
		Return;
	EndIf;

	// Reject transitions the order state machine does not allow; String() makes the
	// enum values safe to concatenate into the message.
	If Not OrderRules.IsTransitionAllowed(CurrentStatus, NewStatus) Then
		Raise "Order status change " + String(CurrentStatus) + " -> " + String(NewStatus)
			+ " is not allowed.";
	EndIf;

	// Mark the write as coming from the waybill process; the object is local, so no reset is needed.
	// Complexity: O(1) time and space.
	OrderObject = OrderRef.GetObject();
	OrderObject.AdditionalProperties.Insert("AllowStatusChange", True);
	OrderObject.Status = NewStatus;
	OrderObject.Write();
EndProcedure          
