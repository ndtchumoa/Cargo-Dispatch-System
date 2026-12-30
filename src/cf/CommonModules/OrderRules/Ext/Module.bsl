// Accepts an unchanged status. Delivered and returned orders cannot change status.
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

// Requires a nonempty route and posted delivery on every segment.
Function AreAllSegmentsDelivered(OrderRef) Export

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

// Returns an empty string for an invoiceable order or the reason it is blocked.
Function GetInvoicingBlocker(OrderRef) Export

	If OrderRef.Status <> Enums.OrderStatus.Delivered Then
		Return "Only orders in status Delivered can be invoiced.";
	EndIf;

	If Not AreAllSegmentsDelivered(OrderRef) Then
		Return "Not every waybill of the order has status Delivered.";
	EndIf;

	If ValueIsFilled(OrderRef.Invoice) And Not OrderRef.Invoice.DeletionMark Then
		Return "The order is already invoiced.";
	EndIf;

	Return "";

EndFunction