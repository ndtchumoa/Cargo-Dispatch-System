// Updates the order and next waybill in the posting transaction. An error rolls back both.
Procedure OnWaybillDetailWrite(Source, Cancel) Export

	If Source.DataExchange.Load Then
		Return;
	EndIf;
	
	SetPrivilegedMode(True);

	If Source.Status = Enums.OrderStatus.InTransit Then
		SetOrderStatus(Source.Order, Enums.OrderStatus.InTransit);

	ElsIf Source.Status = Enums.OrderStatus.Delivered Then
		HandleDelivered(Source);
		DispatchRules.ReleaseVehicleIfAssignmentComplete(Source.Assignment);

	ElsIf Source.Status = Enums.OrderStatus.Returned Then
		SetOrderStatus(Source.Order, Enums.OrderStatus.Returned);
		WriteLogEvent("Shipment.OrderReturned", EventLogLevel.Warning,
			Metadata.Documents.Order, Source.Order, "Order returned: " + Source.Comment);
		DispatchRules.ReleaseVehicleIfAssignmentComplete(Source.Assignment);
	EndIf;

EndProcedure      

Procedure HandleDelivered(Waybill)
	NextSegment = DispatchRules.FindAdjacentSegment(Waybill.RouteSegment, 1);

	If NextSegment <> Undefined Then
		CreateWaitingWaybill(Waybill.Order, NextSegment);
	ElsIf OrderRules.AreAllSegmentsDelivered(Waybill.Order) Then
		SetOrderStatus(Waybill.Order, Enums.OrderStatus.Delivered);
	EndIf;

EndProcedure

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

Procedure SetOrderStatus(OrderRef, NewStatus)
	CurrentStatus = OrderRef.Status;
	If CurrentStatus = NewStatus Then
		Return;
	EndIf;

	If Not OrderRules.IsTransitionAllowed(CurrentStatus, NewStatus) Then
		Raise "Order status change " + String(CurrentStatus) + " -> " + String(NewStatus)
			+ " is not allowed.";
	EndIf;

	OrderObject = OrderRef.GetObject();
	OrderObject.AdditionalProperties.Insert("AllowStatusChange", True);
	OrderObject.Status = NewStatus;
	OrderObject.Write();
EndProcedure          
