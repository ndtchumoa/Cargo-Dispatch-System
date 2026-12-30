// Returns True if an order may move from FromStatus to ToStatus.
// Allowed: PendingProcessing -> InTransit; InTransit -> Delivered | Returned;
// staying in the same status is always allowed. Delivered and Returned are terminal.
// Complexity: O(1).
Function IsTransitionAllowed(FromStatus, ToStatus) Export

	If FromStatus = ToStatus Then
		Return True;
	EndIf;

	If FromStatus = Enums.OrderStatus.PendingProcessing Then
		Return ToStatus = Enums.OrderStatus.InTransit;
	ElsIf FromStatus = Enums.OrderStatus.InTransit Then
		Return ToStatus = Enums.OrderStatus.Delivered
			Or ToStatus = Enums.OrderStatus.Returned;
	EndIf;

	Return False;

EndFunction                       

// Returns True if the route has at least one segment and every segment has a posted
// Delivered waybill, with no waybill of the order in another status.
// Complexity: O(S + W) for S segments and W waybills of the order.
Function AreAllSegmentsDelivered(OrderRef) Export

	// System consistency check/update: must not depend on the caller's object rights.
	SetPrivilegedMode(True);

	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(*) AS SegmentCount
	|FROM
	|	Catalog.RouteSegment AS Segments
	|WHERE
	|	Segments.Owner = &Route
	|	AND Segments.DeletionMark = FALSE
	|;
	|SELECT
	|	COUNT(DISTINCT Waybills.RouteSegment) AS DeliveredCount
	|FROM
	|	Document.WaybillDetail AS Waybills
	|WHERE
	|	Waybills.Order = &Order
	|	AND Waybills.Posted = TRUE
	|	AND Waybills.DeletionMark = FALSE
	|	AND Waybills.Status = &Delivered
	|;
	|SELECT
	|	COUNT(*) AS OpenCount
	|FROM
	|	Document.WaybillDetail AS Waybills
	|WHERE
	|	Waybills.Order = &Order
	|	AND Waybills.DeletionMark = FALSE
	|	AND (Waybills.Posted = FALSE OR Waybills.Status <> &Delivered)";
	Query.SetParameter("Route", OrderRef.Route);
	Query.SetParameter("Order", OrderRef);
	Query.SetParameter("Delivered", Enums.OrderStatus.Delivered);

	Results = Query.ExecuteBatch();
	SegmentCount = Results[0].Unload()[0].SegmentCount;
	DeliveredCount = Results[1].Unload()[0].DeliveredCount;
	OpenCount = Results[2].Unload()[0].OpenCount;

	Return SegmentCount > 0 And SegmentCount = DeliveredCount And OpenCount = 0;

EndFunction

// Returns "" if an invoice may be created for the order, otherwise the blocking reason.
Function GetInvoicingBlocker(OrderRef) Export

	If OrderRef.Status <> Enums.OrderStatus.Delivered Then
		Return "Only orders in status Delivered can be invoiced.";
	EndIf;

	If Not AreAllSegmentsDelivered(OrderRef) Then
		Return "Not every waybill of the order has status Delivered.";
	EndIf;

	// An order linked to a deleted invoice may be invoiced again.
	If ValueIsFilled(OrderRef.Invoice) And Not OrderRef.Invoice.DeletionMark Then
		Return "The order is already invoiced.";
	EndIf;

	Return "";

EndFunction