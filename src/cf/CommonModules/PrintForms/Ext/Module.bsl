// Builds name/phone/address parameters of a customer under the given prefix.
// Complexity: O(1).
Function GetCustomerParameters(CustomerRef, Prefix)

	Parameters = New Structure;
	Parameters.Insert(Prefix + "Name", String(CustomerRef));
	Parameters.Insert(Prefix + "Phone", CustomerRef.Phone);
	Parameters.Insert(Prefix + "Address", CustomerRef.Address);
	Return Parameters;

EndFunction

// Returns the live segments of a route ordered by sequence.
// Complexity: O(S log S) in the database for S segments.
Function GetRouteSegments(RouteRef)

	Query = New Query;
	Query.Text =
	"SELECT
	|	Segments.SequenceNumber AS SequenceNumber,
	|	Segments.StartPoint.Description AS StartName,
	|	Segments.EndPoint.Description AS EndName,
	|	Segments.Length AS Length
	|FROM
	|	Catalog.RouteSegment AS Segments
	|WHERE
	|	Segments.Owner = &Route
	|	AND Segments.DeletionMark = FALSE
	|ORDER BY
	|	Segments.SequenceNumber";
	Query.SetParameter("Route", RouteRef);
	Return Query.Execute().Unload();

EndFunction

// Goods Receipt Note of an order. The fee printed is the stored snapshot.
// Complexity: O(S) for S route segments; one query.
Function GenerateGoodsReceiptNote(OrderRef) Export

	// Edge case: nothing to print for an unsaved order.
	If Not ValueIsFilled(OrderRef) Then
		Raise "Save the order before printing.";
	EndIf;

	Template = Documents.Order.GetTemplate("GoodsReceiptNote");
	Result = New SpreadsheetDocument;
	Result.PrintParametersKey = "PRINT_Order_GoodsReceiptNote";   
	
	// Title block (static text, no parameters).
	Result.Put(Template.GetArea("Title"));

	// Header.
	Area = Template.GetArea("Header");
	Area.Parameters.OrderNumber = OrderRef.Number;
	Area.Parameters.OrderDate = OrderRef.Date;
	Result.Put(Area);

	// Sender and recipient blocks share one area.
	Parameters = GetCustomerParameters(OrderRef.Sender, "Sender");
	For Each Item In GetCustomerParameters(OrderRef.Recipient, "Recipient") Do
		Parameters.Insert(Item.Key, Item.Value);
	EndDo;
	Area = Template.GetArea("Parties");
	FillPropertyValues(Area.Parameters, Parameters);
	Result.Put(Area);

	// One row per route segment; the distance is derived, never stored.
	Result.Put(Template.GetArea("SegmentsHeader"));
	Distance = 0;
	For Each Segment In GetRouteSegments(OrderRef.Route) Do
		Area = Template.GetArea("SegmentsRow");
		FillPropertyValues(Area.Parameters, Segment);
		Result.Put(Area);
		Distance = Distance + Segment.Length;
	EndDo;

	Area = Template.GetArea("Totals");
	Area.Parameters.RouteName = String(OrderRef.Route);
	Area.Parameters.Distance = Distance;
	Area.Parameters.Weight = OrderRef.Weight;
	Area.Parameters.DeclaredValue = OrderRef.DeclaredValue;
	Area.Parameters.ShippingFee = OrderRef.ShippingFee;
	Result.Put(Area);

	Result.Put(Template.GetArea("Signatures"));
	Return Result;

EndFunction

// Dispatch Order of a posted assignment.
// Complexity: O(N) for N lines; one query.
Function GenerateDispatchOrder(AssignmentRef) Export

	// Strict: a draft is not a dispatch instruction.
	If Not ValueIsFilled(AssignmentRef) Or Not AssignmentRef.Posted Then
		Raise "Only a posted assignment can be printed.";
	EndIf;

	Template = Documents.Assignment.GetTemplate("DispatchOrder");
	Result = New SpreadsheetDocument;
	Result.PrintParametersKey = "PRINT_Assignment_DispatchOrder";
	
	Result.Put(Template.GetArea("Title"));

	Area = Template.GetArea("Header");
	Area.Parameters.AssignmentNumber = AssignmentRef.Number;
	Area.Parameters.AssignmentDate = AssignmentRef.Date;
	Result.Put(Area);

	Segment = AssignmentRef.RouteSegment;
	Vehicle = AssignmentRef.Vehicle;
	Staff = AssignmentRef.DeliveryStaff;

	Area = Template.GetArea("Info");
	Area.Parameters.SegmentName = String(Segment);
	Area.Parameters.StartPoint = String(Segment.StartPoint);
	Area.Parameters.EndPoint = String(Segment.EndPoint);
	Area.Parameters.SegmentLength = Segment.Length;
	Area.Parameters.ShiftText = DispatchRules.GetShiftPresentation(AssignmentRef.Shift);
	Area.Parameters.StaffName = String(Staff);
	Area.Parameters.StaffPhone = Staff.Phone;
	Area.Parameters.VehiclePlate = Vehicle.Code;
	Area.Parameters.VehicleType = String(Vehicle.VehicleType);
	Area.Parameters.Capacity = Vehicle.LoadCapacity;
	Result.Put(Area);

	Query = New Query;
	Query.Text =
	"SELECT
	|	Lines.LineNumber AS LineNumber,
	|	Lines.Order.Number AS OrderNumber,
	|	Lines.Order.Date AS OrderDate,
	|	Lines.Order.Sender AS Sender,
	|	Lines.Order.Recipient AS Recipient,
	|	Lines.Order.Weight AS Weight
	|FROM
	|	Document.Assignment.Orders AS Lines
	|WHERE
	|	Lines.Ref = &Ref
	|ORDER BY
	|	Lines.LineNumber";
	Query.SetParameter("Ref", AssignmentRef);

	Result.Put(Template.GetArea("OrdersHeader"));
	TotalWeight = 0;
	For Each Line In Query.Execute().Unload() Do
		Area = Template.GetArea("OrdersRow");
		FillPropertyValues(Area.Parameters, Line);
		Result.Put(Area);
		TotalWeight = TotalWeight + Line.Weight;
	EndDo;

	Area = Template.GetArea("Totals");
	Area.Parameters.TotalWeight = TotalWeight;
	Area.Parameters.Capacity = Vehicle.LoadCapacity;
	Result.Put(Area);

	Result.Put(Template.GetArea("Signatures"));
	Return Result;

EndFunction

// Delivery Confirmation Note of a delivered waybill.
// Complexity: O(1).
Function GenerateDeliveryConfirmationNote(WaybillRef) Export

	// Strict: the note confirms a completed handover only.
	If Not ValueIsFilled(WaybillRef) Or WaybillRef.Status <> Enums.OrderStatus.Delivered Then
		Raise "Only a delivered waybill can be printed.";
	EndIf;

	Template = Documents.WaybillDetail.GetTemplate("DeliveryConfirmationNote");
	Result = New SpreadsheetDocument;
	Result.PrintParametersKey = "PRINT_WaybillDetail_DeliveryConfirmationNote";
	
	Result.Put(Template.GetArea("Title"));
	
	Area = Template.GetArea("Header");
	Area.Parameters.WaybillNumber = WaybillRef.Number;
	Area.Parameters.WaybillDate = WaybillRef.Date;
	Result.Put(Area);

	OrderRef = WaybillRef.Order;
	Segment = WaybillRef.RouteSegment;
	Assignment = WaybillRef.Assignment;

	Area = Template.GetArea("Body");
	Area.Parameters.OrderNumber = OrderRef.Number;
	Area.Parameters.Sender = String(OrderRef.Sender);
	Area.Parameters.Recipient = String(OrderRef.Recipient);
	Area.Parameters.StartPoint = String(Segment.StartPoint);
	Area.Parameters.EndPoint = String(Segment.EndPoint);
	Area.Parameters.VehiclePlate = Assignment.Vehicle.Code;
	Area.Parameters.StaffName = String(Assignment.DeliveryStaff);
	Area.Parameters.PickupTime = WaybillRef.PickupTime;
	Area.Parameters.DeliveryTime = WaybillRef.DeliveryTime;
	Area.Parameters.Weight = OrderRef.Weight;
	Result.Put(Area);

	Result.Put(Template.GetArea("Signatures"));
	Return Result;

EndFunction

// Shipping Invoice. Totals are summed from the printed rows, matching the form total.
// Complexity: O(N) for N orders; one query.
Function GenerateShippingInvoice(InvoiceRef) Export

	If Not ValueIsFilled(InvoiceRef) Then
		Raise "Save the invoice before printing.";
	EndIf;

	Template = Documents.Invoice.GetTemplate("ShippingInvoice");
	Result = New SpreadsheetDocument;
	Result.PrintParametersKey = "PRINT_Invoice_ShippingInvoice";
	
	Result.Put(Template.GetArea("Title"));
	
	Area = Template.GetArea("Header");
	Area.Parameters.InvoiceNumber = InvoiceRef.Number;
	Area.Parameters.CreatedTime = InvoiceRef.CreatedTime;
	Area.Parameters.StatusText = String(InvoiceRef.Status);
	Result.Put(Area);

	Area = Template.GetArea("Customer");
	FillPropertyValues(Area.Parameters, GetCustomerParameters(InvoiceRef.Customer, "Customer"));
	Result.Put(Area);

	Query = New Query;
	Query.Text =
	"SELECT
	|	InvoiceRows.LineNumber AS LineNumber,
	|	Orders.Number AS OrderNumber,
	|	Orders.Date AS OrderDate,
	|	Orders.Route AS Route,
	|	Orders.Weight AS Weight,
	|	Orders.ShippingFee AS ShippingFee,
	|	Orders.DeclaredValue AS DeclaredValue,
	|	Orders.ShippingFee + Orders.DeclaredValue AS LineTotal
	|FROM
	|	Document.Invoice.Orders AS InvoiceRows
	|		INNER JOIN Document.Order AS Orders
	|		ON InvoiceRows.Order = Orders.Ref
	|WHERE
	|	InvoiceRows.Ref = &Ref
	|ORDER BY
	|	InvoiceRows.LineNumber";
	Query.SetParameter("Ref", InvoiceRef);

	Result.Put(Template.GetArea("RowsHeader"));
	TotalFee = 0;
	TotalDeclared = 0;
	For Each Line In Query.Execute().Unload() Do
		Area = Template.GetArea("Row");
		FillPropertyValues(Area.Parameters, Line);
		Result.Put(Area);
		TotalFee = TotalFee + Line.ShippingFee;
		TotalDeclared = TotalDeclared + Line.DeclaredValue;
	EndDo;

	Area = Template.GetArea("Totals");
	Area.Parameters.TotalShippingFee = TotalFee;
	Area.Parameters.TotalDeclaredValue = TotalDeclared;
	Area.Parameters.TotalAmount = TotalFee + TotalDeclared;
	Result.Put(Area);

	// Payment status line.
	Area = Template.GetArea("PaymentInfo");
	If InvoiceRef.Status = Enums.InvoiceStatus.Paid Then
		Area.Parameters.PaymentText = "PAID on " + Format(InvoiceRef.CompletedTime, "DLF=DT");
	Else
		Area.Parameters.PaymentText = "UNPAID";
	EndIf;
	Result.Put(Area);

	Return Result;

EndFunction