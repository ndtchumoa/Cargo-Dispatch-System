Procedure Filling(FillingData, StandardProcessing)

	If Not ValueIsFilled(Status) Then
		Status = Enums.OrderStatus.PendingProcessing;
	EndIf;

EndProcedure

Procedure BeforeWrite(Cancel, WriteMode, PostingMode)

	If DataExchange.Load Then
		Return;
	EndIf;  
	
	If Not ValueIsFilled(Date) Then
		Date = CurrentSessionDate();
	EndIf;

	StoredStatus = Undefined;
	If Not IsNew() Then
		StoredStatus = Ref.Status;
		If Weight <> Ref.Weight Or Route <> Ref.Route Then
			ValidateAssignmentChange(Cancel);
			If Cancel Then
				Return;
			EndIf;
		EndIf;
	EndIf;

	If DeletionMark Then
		If Status <> Enums.OrderStatus.PendingProcessing Then
			ReportError("Only orders in status PendingProcessing can be marked for deletion.", "Status", Cancel);
		ElsIf Not IsNew() And DispatchRules.IsOrderInPostedAssignment(Ref) Then
			ReportError("The order is listed in a posted assignment: undo that posting first.", "Status", Cancel);
		EndIf;
		Return;
	EndIf; 
	
	AllowFlag = Undefined;
	If StoredStatus <> Undefined And Status <> StoredStatus Then
		If Not (AdditionalProperties.Property("AllowStatusChange", AllowFlag) And AllowFlag = True) Then
			ReportError("Order status can only be changed by the waybill process.", "Status", Cancel);
			Return;
		EndIf;
	EndIf;
	
	IsEditable = (StoredStatus = Undefined)
		Or (StoredStatus = Enums.OrderStatus.PendingProcessing
			And Status = Enums.OrderStatus.PendingProcessing);

	If IsEditable Then
		ValidateEditableOrder(Cancel);
		If Not Cancel Then
			RecalculateShippingFee(Cancel);
		EndIf;
	Else
		ValidateFrozenOrder(StoredStatus, Cancel);
	EndIf;

EndProcedure

Procedure ValidateAssignmentChange(Cancel)

	// Posting locks the same orders before checking the vehicle load.
	Locks = New DataLock;
	OrderLock = Locks.Add("Document.Order");
	OrderLock.SetValue("Ref", Ref);
	OrderLock.Mode = DataLockMode.Exclusive;
	Locks.Lock();

	If DispatchRules.IsOrderInPostedAssignment(Ref) Then
		If Weight <> Ref.Weight Then
			ReportError("Undo the open assignment before changing the order weight.", "Weight", Cancel);
		EndIf;
		If Route <> Ref.Route Then
			ReportError("Undo the open assignment before changing the order route.", "Route", Cancel);
		EndIf;
	EndIf;

EndProcedure

Procedure ValidateEditableOrder(Cancel)

	If IsNew() And Status <> Enums.OrderStatus.PendingProcessing Then
		ReportError("A new order must have status PendingProcessing.", "Status", Cancel);
	EndIf;

	If Not ValueIsFilled(Sender) Then
		ReportError("Sender is required.", "Sender", Cancel);
	EndIf;
	If Not ValueIsFilled(Recipient) Then
		ReportError("Recipient is required.", "Recipient", Cancel);
	EndIf;
	If Not ValueIsFilled(Route) Then
		ReportError("Route is required.", "Route", Cancel);
	EndIf;

	If ValueIsFilled(Sender) And Sender = Recipient Then
		ReportError("Sender and Recipient must be different customers.", "Recipient", Cancel);
	EndIf;

	If ValueIsFilled(Sender) And Sender.DeletionMark Then
		ReportError("Sender is marked for deletion.", "Sender", Cancel);
	EndIf;
	If ValueIsFilled(Recipient) And Recipient.DeletionMark Then
		ReportError("Recipient is marked for deletion.", "Recipient", Cancel);
	EndIf;

	If Weight <= 0 Then
		ReportError("Weight must be greater than 0.", "Weight", Cancel);
	EndIf;
	If DeclaredValue < 0 Then
		ReportError("DeclaredValue must not be negative.", "DeclaredValue", Cancel);
	EndIf;

	If ValueIsFilled(Route) Then
		If Route.DeletionMark Then
			ReportError("The selected route is marked for deletion.", "Route", Cancel);
		EndIf;
		If Route.Status <> Enums.RouteStatus.Active Then
			ReportError("Only routes with status Active can be used.", "Route", Cancel);
		EndIf;
		For Each Issue In FreightRates.GetRouteIntegrityIssues(Route) Do
			ReportError("Route: " + Issue, "Route", Cancel);
		EndDo;
	EndIf;  
	
	If ValueIsFilled(Invoice) Then
		ReportError("An order cannot have an invoice before it is delivered.", "Invoice", Cancel);
	EndIf;

EndProcedure

Procedure RecalculateShippingFee(Cancel)

	Result = FreightRates.CalculateShippingFee(Route, Weight, Date);
	If Result.Success Then
		ShippingFee = Result.Fee;
	Else
		ReportError(Result.ErrorText, "Weight", Cancel);
	EndIf;

EndProcedure

Procedure ValidateFrozenOrder(StoredStatus, Cancel)

	If Not OrderRules.IsTransitionAllowed(StoredStatus, Status) Then
		ReportError("Status change " + StoredStatus + " -> " + Status + " is not allowed.", "Status", Cancel);
	EndIf;

	If Sender <> Ref.Sender Or Recipient <> Ref.Recipient Or Route <> Ref.Route
		Or Weight <> Ref.Weight Or DeclaredValue <> Ref.DeclaredValue
		Or ShippingFee <> Ref.ShippingFee Or Date <> Ref.Date Then
		ReportError("Only Status and Comment can be changed once the order has left PendingProcessing.", "Status", Cancel);
	EndIf;  
	
	If ValueIsFilled(Invoice) And Status <> Enums.OrderStatus.Delivered Then
		ReportError("Only a Delivered order can be linked to an invoice.", "Invoice", Cancel);
	EndIf;

	StoredInvoice = Ref.Invoice;
	If ValueIsFilled(StoredInvoice) And Invoice <> StoredInvoice
		And StoredInvoice.Status = Enums.InvoiceStatus.Paid Then
		ReportError("The order is linked to a paid invoice and cannot be relinked.", "Invoice", Cancel);
	EndIf;

EndProcedure

Procedure ReportError(MessageText, FieldName, Cancel)

	Message = New UserMessage;
	Message.Text = MessageText;
	Message.Field = FieldName;
	Message.SetData(ThisObject);
	Message.Message();
	Cancel = True;

EndProcedure

Procedure OnCopy(CopiedObject)

	Status = Enums.OrderStatus.PendingProcessing;
	Invoice = Documents.Invoice.EmptyRef();
	ShippingFee = 0;

EndProcedure