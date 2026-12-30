// Generated based on Order: defaults and the delivery gate (spec 3.4).
Procedure Filling(FillingData, StandardProcessing)

	Status = Enums.InvoiceStatus.Unpaid;
	CreatedTime = CurrentSessionDate();

	If TypeOf(FillingData) = Type("DocumentRef.Order") Then
		Blocker = OrderRules.GetInvoicingBlocker(FillingData);
		// Raising aborts the "create based on" action and shows the reason.
		If Blocker <> "" Then
			Raise Blocker;
		EndIf;
		Customer = FillingData.Sender;
		Orders.Add().Order = FillingData;
	EndIf;

EndProcedure

Procedure BeforeWrite(Cancel, WriteMode, PostingMode)

	If DataExchange.Load Then
		Return;
	EndIf;

	StoredStatus = Undefined;
	If Not IsNew() Then
		StoredStatus = Ref.Status;
	EndIf;

	// I1: a paid invoice is immutable (audit trail), including deletion marking.
	If StoredStatus = Enums.InvoiceStatus.Paid Then
		If Status <> Enums.InvoiceStatus.Paid Or DeletionMark Or HasPaidInvoiceChanged() Then
			ReportError("A paid invoice cannot be changed or deleted.", "Status", Cancel);
		EndIf;
		Return;
	EndIf;

	// I2: only an unpaid invoice may be marked for deletion; no further checks.
	If DeletionMark Then
		Return;
	EndIf;

	// I3: creation and status rules.
	If IsNew() Then
		If Status <> Enums.InvoiceStatus.Unpaid Then
			ReportError("A new invoice must be Unpaid.", "Status", Cancel);
		EndIf;
		If Not ValueIsFilled(CreatedTime) Then
			CreatedTime = CurrentSessionDate();
		EndIf;
	ElsIf CreatedTime <> Ref.CreatedTime Then
		ReportError("CreatedTime cannot be changed.", "CreatedTime", Cancel);
	EndIf;

	// I4: Unpaid -> Paid stamps CompletedTime automatically (spec 3.4).
	If Status = Enums.InvoiceStatus.Paid Then
		CompletedTime = CurrentSessionDate();
	ElsIf ValueIsFilled(CompletedTime) Then
		ReportError("CompletedTime can be set only by registering a payment.", "CompletedTime", Cancel);
	EndIf;

	ValidateOrders(Cancel);

EndProcedure

// Rules I5-I8 on the order list. Complexity: O(N) queries for N orders.
Procedure ValidateOrders(Cancel)

	// I5: at least one order and a payer.
	If Orders.Count() = 0 Then
		ReportError("At least one order is required.", "", Cancel);
		Return;
	EndIf;
	If Not ValueIsFilled(Customer) Then
		ReportError("Customer is required.", "Customer", Cancel);
	EndIf;

	Seen = New Map;
	For Each Line In Orders Do

		// I6: no duplicates.
		If Seen[Line.Order] <> Undefined Then
			ReportError("Row " + Line.LineNumber + ": duplicate order.", "", Cancel);
			Continue;
		EndIf;
		Seen[Line.Order] = True;

		// I7: the order must be fully delivered and not invoiced elsewhere (constraint #5).
		LinkedInvoice = Line.Order.Invoice;
		If ValueIsFilled(LinkedInvoice) And LinkedInvoice <> Ref And Not LinkedInvoice.DeletionMark Then
			ReportError("Row " + Line.LineNumber + ": the order is already invoiced.", "", Cancel);
		ElsIf Line.Order.Status <> Enums.OrderStatus.Delivered
			Or Not OrderRules.AreAllSegmentsDelivered(Line.Order) Then
			ReportError("Row " + Line.LineNumber + ": the order is not fully delivered.", "", Cancel);
		EndIf;

		// I8: all orders must share the payer.
		If Line.Order.Sender <> Customer Then
			ReportError("Row " + Line.LineNumber + ": the Sender differs from the invoice Customer.", "", Cancel);
		EndIf;

	EndDo;

EndProcedure

// Keeps Order.Invoice consistent with the Orders list (same transaction as the write).
// Complexity: O(N + L) for N list rows and L currently linked orders.
Procedure OnWrite(Cancel)

	If DataExchange.Load Then
		Return;
	EndIf;

	Query = New Query;
	Query.Text =
	"SELECT
	|	Orders.Ref AS Ref
	|FROM
	|	Document.Order AS Orders
	|WHERE
	|	Orders.Invoice = &Invoice";
	Query.SetParameter("Invoice", Ref);
	Linked = Query.Execute().Unload().UnloadColumn("Ref");

	// A deleted invoice wants no orders; otherwise the list is the source of truth.
	Wanted = New Array;
	If Not DeletionMark Then
		Wanted = Orders.UnloadColumn("Order");
	EndIf;

	// Attach newly listed orders.
	For Each OrderRef In Wanted Do
		If Linked.Find(OrderRef) = Undefined Then
			SetOrderInvoice(OrderRef, Ref);
		EndIf;
	EndDo;

	// Detach orders removed from the list (or all, when deleted).
	For Each OrderRef In Linked Do
		If Wanted.Find(OrderRef) = Undefined Then
			SetOrderInvoice(OrderRef, Documents.Invoice.EmptyRef());
		EndIf;
	EndDo;

EndProcedure

Procedure SetOrderInvoice(OrderRef, InvoiceRef)

	// System consistency check/update: must not depend on the caller's object rights.
	SetPrivilegedMode(True);
	
	OrderObject = OrderRef.GetObject();
	OrderObject.Invoice = InvoiceRef;
	OrderObject.Write();

EndProcedure

// True if header or order list differ from the stored paid invoice.
Function HasPaidInvoiceChanged()

	If Customer <> Ref.Customer Or CreatedTime <> Ref.CreatedTime Or CompletedTime <> Ref.CompletedTime Then
		Return True;
	EndIf;

	CurrentOrders = Orders.UnloadColumn("Order");
	StoredOrders = Ref.GetObject().Orders.UnloadColumn("Order");
	If CurrentOrders.Count() <> StoredOrders.Count() Then
		Return True;
	EndIf;

	For Index = 0 To CurrentOrders.UBound() Do
		If CurrentOrders[Index] <> StoredOrders[Index] Then
			Return True;
		EndIf;
	EndDo;

	Return False;

EndFunction

Procedure ReportError(MessageText, FieldName, Cancel)

	Message = New UserMessage;
	Message.Text = MessageText;
	If FieldName <> "" Then
		Message.Field = FieldName;
	EndIf;
	Message.SetData(ThisObject);
	Message.Message();
	Cancel = True;

EndProcedure