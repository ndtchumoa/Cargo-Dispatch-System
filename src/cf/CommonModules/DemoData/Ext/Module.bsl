// Generates a demo history (orders, assignments, waybills, invoices) by driving the
// REAL object modules, so every business rule still runs.
// Complexity: O(N * S) document writes for N orders with S segments each.
Function Generate() Export

	SetPrivilegedMode(True);

	FirstDay = Date(2026, 8, 3);
	OrdersToCreate = 64;
	LastMoment = FirstDay + OrdersToCreate * 86400 - 1;

	// Guard: never generate twice into the same period.
	GuardQuery = New Query;
	GuardQuery.Text =
	"SELECT TOP 1
	|	Orders.Ref AS Ref
	|FROM
	|	Document.Order AS Orders
	|WHERE
	|	Orders.Date BETWEEN &FromDate AND &ToDate";
	GuardQuery.SetParameter("FromDate", FirstDay);
	GuardQuery.SetParameter("ToDate", LastMoment);
	If Not GuardQuery.Execute().IsEmpty() Then
		Return "Demo data already exists in this period. Nothing was created.";
	EndIf;

	Customers = GetRefs(
	"SELECT Items.Ref AS Ref FROM Catalog.Customer AS Items
	|WHERE Items.DeletionMark = FALSE ORDER BY Items.Description");
	StaffList = GetRefs(
	"SELECT Items.Ref AS Ref FROM Catalog.DeliveryStaff AS Items
	|WHERE Items.DeletionMark = FALSE ORDER BY Items.Description");
	RouteList = GetRefs(
	"SELECT Items.Ref AS Ref FROM Catalog.Route AS Items
	|WHERE Items.DeletionMark = FALSE
	|	AND Items.Status = VALUE(Enum.RouteStatus.Active) ORDER BY Items.Description");

	If Customers.Count() < 2 Or StaffList.Count() = 0 Or RouteList.Count() = 0 Then
		Return "Not enough master data (customers, staff or active routes).";
	EndIf;

	Weights = New Array;
	For Each Value In StrSplit("50,100,150,200,300,400,500,800,1000,1200,1500", ",") Do
		Weights.Add(Number(Value));
	EndDo;

	// C = complete, R = returned, W = waiting at a hub, P = left pending.
	Pattern = "CCCCCCRWPC";
	AllowReturns = Constants.AllowReturns.Get();
	Rng = New RandomNumberGenerator(20261014);

	Created = 0;
	Failed = 0;
	Problems = New Array;

	For Index = 0 To OrdersToCreate - 1 Do
		Mode = Mid(Pattern, Index % 10 + 1, 1);
		If Mode = "R" And Not AllowReturns Then
			Mode = "C";
		EndIf;

		BeginTransaction();
		Try
			CreateOneOrder(Index, Mode, FirstDay + Index * 86400, Customers, StaffList,
				RouteList, Weights, Rng);
			CommitTransaction();
			Created = Created + 1;
		Except
			RollbackTransaction();
			Failed = Failed + 1;
			If Problems.Count() < 5 Then
				Problems.Add("Order #" + (Index + 1) + ": " + BriefErrorDescription(ErrorInfo()));
			EndIf;
		EndTry;
	EndDo;

	Summary = "Created " + Created + " orders, failed " + Failed + ".";
	If Problems.Count() > 0 Then
		Summary = Summary + Chars.LF + StrConcat(Problems, Chars.LF);
	EndIf;
	Return Summary;

EndFunction

// Builds one order and drives it through its life cycle according to Mode.
// Complexity: O(S) segments, each with an assignment and two waybill writes.
Procedure CreateOneOrder(Index, Mode, DayStart, Customers, StaffList, RouteList, Weights, Rng)

	RouteRef = RouteList[Rng.RandomNumber(0, RouteList.Count() - 1)];
	Segments = GetSegments(RouteRef);
	If Segments.Count() = 0 Then
		Raise "The route has no segments.";
	EndIf;
	// A single-segment route cannot wait at a hub.
	If Mode = "W" And Segments.Count() = 1 Then
		Mode = "C";
	EndIf;

	SenderIndex = Rng.RandomNumber(0, Customers.Count() - 1);
	RecipientIndex = (SenderIndex + 1 + Rng.RandomNumber(0, Customers.Count() - 2)) % Customers.Count();
	Weight = Weights[Rng.RandomNumber(0, Weights.Count() - 1)];

	OrderDate = DayStart + 6 * 3600;
	OrderObject = Documents.Order.CreateDocument();
	OrderObject.Date = OrderDate;     
	OrderObject.Status = Enums.OrderStatus.PendingProcessing;
	OrderObject.Sender = Customers[SenderIndex];
	OrderObject.Recipient = Customers[RecipientIndex];
	OrderObject.Route = RouteRef;
	OrderObject.Weight = Weight;
	OrderObject.DeclaredValue = Weight * Rng.RandomNumber(10, 80) * 1000;
	OrderObject.Write();
	OrderRef = OrderObject.Ref;

	If Mode = "P" Then
		Return;
	EndIf;

	CurrentTime = OrderDate + 3600;
	LastSegment = Segments.Count() - 1;

	For SegmentIndex = 0 To LastSegment Do
		SegmentRef = Segments[SegmentIndex].Ref;
		TravelSeconds = Round(Segments[SegmentIndex].Length / 80 * 3600, 0);

		// Assignment: staff rotates per segment; vehicle must be free and large enough.
		AssignmentObject = Documents.Assignment.CreateDocument();
		AssignmentObject.Date = CurrentTime;
		AssignmentObject.RouteSegment = SegmentRef;
		AssignmentObject.DeliveryStaff = StaffList[(Index + SegmentIndex) % StaffList.Count()];
		AssignmentObject.Vehicle = PickVehicle(Weight, CurrentTime, Index + SegmentIndex);
		AssignmentObject.Shift = ?(Hour(CurrentTime) < 12, "MorningShift", "AfternoonShift");
		AssignmentObject.Orders.Add().Order = OrderRef;
		AssignmentObject.Write(DocumentWriteMode.Posting);

		PickupTime = CurrentTime + 900;
		DeliveryTime = PickupTime + TravelSeconds;

		// Pickup: the first segment creates the waybill, later ones complete the waiting one.
		If SegmentIndex = 0 Then
			WaybillObject = Documents.WaybillDetail.CreateDocument();
			WaybillObject.Order = OrderRef;
			WaybillObject.RouteSegment = SegmentRef;
		Else
			WaitingWaybill = DispatchRules.FindWaybill(OrderRef, SegmentRef);
			If WaitingWaybill = Undefined Then
				Raise "The waiting waybill was not created by the cascade.";
			EndIf;
			WaybillObject = WaitingWaybill.GetObject();
		EndIf;
		WaybillObject.Date = PickupTime;
		WaybillObject.Assignment = AssignmentObject.Ref;
		WaybillObject.Status = Enums.OrderStatus.InTransit;
		WaybillObject.PickupTime = PickupTime;
		WaybillObject.Write(DocumentWriteMode.Posting);

		// Incident on the first segment.
		If Mode = "R" And SegmentIndex = 0 Then
			WaybillObject = WaybillObject.Ref.GetObject();
			WaybillObject.Status = Enums.OrderStatus.Returned;
			WaybillObject.DeliveryTime = DeliveryTime;
			WaybillObject.Comment = "Damaged goods returned to the sender.";
			WaybillObject.Write(DocumentWriteMode.Posting);
			Return;
		EndIf;

		// Handover at the end of the segment.
		WaybillObject = WaybillObject.Ref.GetObject();
		WaybillObject.Status = Enums.OrderStatus.Delivered;
		WaybillObject.DeliveryTime = DeliveryTime;
		WaybillObject.Write(DocumentWriteMode.Posting);

		// Leave the goods waiting at the first hub.
		If Mode = "W" And SegmentIndex = 0 Then
			Return;
		EndIf;

		CurrentTime = DeliveryTime + 600;
	EndDo;

	// Invoice for about 75% of completed orders; 60% of those are paid.
	If Rng.RandomNumber(1, 100) > 75 Then
		Return;
	EndIf;

	InvoiceObject = Documents.Invoice.CreateDocument();
	InvoiceObject.Date = CurrentTime + 7200;
	InvoiceObject.CreatedTime = InvoiceObject.Date;
	InvoiceObject.Customer = Customers[SenderIndex];
	InvoiceObject.Status = Enums.InvoiceStatus.Unpaid;
	InvoiceObject.Orders.Add().Order = OrderRef;
	InvoiceObject.Write();

	If Rng.RandomNumber(1, 100) <= 60 Then
		InvoiceObject = InvoiceObject.Ref.GetObject();
		InvoiceObject.Status = Enums.InvoiceStatus.Paid;
		InvoiceObject.CompletedTime = InvoiceObject.CreatedTime + Rng.RandomNumber(1, 120) * 3600;
		InvoiceObject.Write();
	EndIf;

EndProcedure

// Returns the references from a query that selects a single column named Ref.
Function GetRefs(QueryText)

	Query = New Query;
	Query.Text = QueryText;

	QueryResult = Query.Execute();
	ResultTable = QueryResult.Unload();
	ResultArray = ResultTable.UnloadColumn("Ref");

	Return ResultArray;

EndFunction

// Segments of a route in travelling order.
Function GetSegments(RouteRef)

	Query = New Query;
	Query.Text =
	"SELECT
	|	Segments.Ref AS Ref,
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

// Active vehicle with enough capacity and no assignment dated later than OnDate
// (a back-dated assignment on a busier vehicle would be rejected by HasNewerAssignment).
Function PickVehicle(Weight, OnDate, Offset)

	Query = New Query;
	Query.Text =
	"SELECT
	|	Vehicles.Ref AS Ref
	|FROM
	|	Catalog.Vehicle AS Vehicles
	|WHERE
	|	Vehicles.Status = VALUE(Enum.VehicleStatus.Active)
	|	AND Vehicles.DeletionMark = FALSE
	|	AND Vehicles.LoadCapacity >= &Weight
	|	AND Vehicles.Ref NOT IN
	|			(SELECT
	|				Assignments.Vehicle
	|			FROM
	|				Document.Assignment AS Assignments
	|			WHERE
	|				Assignments.Posted = TRUE
	|				AND Assignments.Date > &OnDate)
	|ORDER BY
	|	Vehicles.Code";
	Query.SetParameter("Weight", Weight);
	Query.SetParameter("OnDate", OnDate);

	Candidates = Query.Execute().Unload().UnloadColumn("Ref");
	If Candidates.Count() = 0 Then
		Raise "No free vehicle for this date and weight.";
	EndIf;
	Return Candidates[Offset % Candidates.Count()];

EndFunction