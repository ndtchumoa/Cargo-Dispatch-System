Procedure BeforeWrite(Cancel, WriteMode, PostingMode)

	If DataExchange.Load Then
		Return;
	EndIf;      
	
	ValidateDriverOwnership(Cancel);
	If Cancel Then
		Return;
	EndIf;

	If DeletionMark Or WriteMode = DocumentWriteMode.UndoPosting Then
		If Status <> Enums.OrderStatus.PendingProcessing Then
			ReportError("Only a waiting waybill (PendingProcessing) can be deleted or unposted.", "Status", Cancel);
		EndIf;
		Return;
	EndIf;

	If WriteMode = DocumentWriteMode.Write Then
		WriteMode = DocumentWriteMode.Posting;
	EndIf;

	StoredStatus = Undefined;
	If Not IsNew() Then
		StoredStatus = Ref.Status;
	EndIf;

	FillAutomaticTimes();
	ValidateWaybill(StoredStatus, Cancel);

EndProcedure

Procedure ValidateWaybill(StoredStatus, Cancel)

	If Not ValueIsFilled(Order) Or Not ValueIsFilled(RouteSegment) Then
		ReportError("Order and RouteSegment are required.", "Order", Cancel);
		Return;
	EndIf;
	If Order.Route <> RouteSegment.Owner Then
		ReportError("The segment does not belong to the route of the order.", "RouteSegment", Cancel);
	EndIf;

	Existing = DispatchRules.FindWaybill(Order, RouteSegment);
	If Existing <> Undefined And Existing <> Ref Then
		ReportError("A waybill for this order and segment already exists.", "RouteSegment", Cancel);
	EndIf;  
	
	If Order.DeletionMark Then
			ReportError("The order is marked for deletion.", "Order", Cancel);
	EndIf;

	If StoredStatus = Undefined Then
		If Status <> Enums.OrderStatus.PendingProcessing And Status <> Enums.OrderStatus.InTransit Then
			ReportError("A new waybill must start as PendingProcessing or InTransit.", "Status", Cancel);
		EndIf;
		Issue = DispatchRules.GetSequenceIssue(Order, RouteSegment);
		If Issue <> "" Then
			ReportError(Issue, "RouteSegment", Cancel);
		EndIf;
		If Status = Enums.OrderStatus.PendingProcessing
			And DispatchRules.FindAdjacentSegment(RouteSegment, -1) = Undefined Then
			ReportError("The first segment cannot be created in waiting state.", "Status", Cancel);
		EndIf;
	Else
		If Not OrderRules.IsTransitionAllowed(StoredStatus, Status) Then
			ReportError("Status change " + StoredStatus + " -> " + Status + " is not allowed.", "Status", Cancel);
		EndIf;
		If Order <> Ref.Order Or RouteSegment <> Ref.RouteSegment Then
			ReportError("Order and RouteSegment cannot be changed.", "Order", Cancel);
		EndIf;
		If StoredStatus <> Enums.OrderStatus.PendingProcessing
			And (Assignment <> Ref.Assignment Or PickupTime <> Ref.PickupTime) Then
			ReportError("Assignment and PickupTime cannot be changed after pickup.", "Assignment", Cancel);
		EndIf;
		If (StoredStatus = Enums.OrderStatus.Delivered Or StoredStatus = Enums.OrderStatus.Returned)
			And DeliveryTime <> Ref.DeliveryTime Then
			ReportError("DeliveryTime cannot be changed on a closed waybill.", "DeliveryTime", Cancel);
		EndIf;   
		If StoredStatus = Enums.OrderStatus.Returned And ReturnTime <> Ref.ReturnTime Then
			ReportError("ReturnTime cannot be changed on a closed waybill.", "ReturnTime", Cancel);
		EndIf;
	EndIf;

	If Status = Enums.OrderStatus.PendingProcessing Then
		If ValueIsFilled(Assignment) Or ValueIsFilled(PickupTime) Then
			ReportError("A waiting waybill must not have Assignment or PickupTime.", "Assignment", Cancel);
		EndIf;
		
	Else
		If Not ValueIsFilled(Assignment) Then
			ReportError("Assignment is required from pickup onwards.", "Assignment", Cancel);
		Else
			ValidateAssignmentLink(Cancel);
			IsPickup = (Status = Enums.OrderStatus.InTransit)
				And (StoredStatus = Undefined Or StoredStatus = Enums.OrderStatus.PendingProcessing);
			If IsPickup And Not DispatchRules.IsAssignmentOpen(Assignment) Then
				ReportError("The assignment no longer holds its vehicle (released or replaced).", "Assignment", Cancel);
			EndIf;
		EndIf;
	EndIf;			

	If Status = Enums.OrderStatus.Delivered And DeliveryTime < PickupTime Then
		ReportError("DeliveryTime must not be earlier than PickupTime.", "DeliveryTime", Cancel);
	EndIf;

	If Status = Enums.OrderStatus.Returned Then
		If Not Constants.AllowReturns.Get() Then
			ReportError("The return flow is disabled (Constant AllowReturns).", "Status", Cancel);
		EndIf;
		If IsBlankString(Comment) Then
			ReportError("Comment (reason of return) is required.", "Comment", Cancel);
		EndIf;
	EndIf; 
	
	If Status <> Enums.OrderStatus.Returned And ValueIsFilled(ReturnTime) Then
		ReportError("ReturnTime is allowed only for a returned waybill.", "ReturnTime", Cancel);
	EndIf;
	If Status = Enums.OrderStatus.Returned
		And ValueIsFilled(PickupTime) And ReturnTime < PickupTime Then
		ReportError("ReturnTime must not be earlier than PickupTime.", "ReturnTime", Cancel);
	EndIf;

EndProcedure

Procedure ValidateAssignmentLink(Cancel)

	If Not Assignment.Posted Then
		ReportError("The assignment is not posted.", "Assignment", Cancel);
	EndIf;
	If Assignment.RouteSegment <> RouteSegment Then
		ReportError("The assignment is for a different segment.", "Assignment", Cancel);
	EndIf;
	If Not DispatchRules.IsOrderInAssignment(Assignment, Order) Then
		ReportError("The order is not listed in the assignment.", "Assignment", Cancel);
	EndIf;

EndProcedure

Procedure Posting(Cancel, PostingMode)

	RegisterRecords.ShipmentStatusByPoint.Write = True;

	ReceiptRecord = RegisterRecords.ShipmentStatusByPoint.AddReceipt();
	ReceiptRecord.Period = Date;
	ReceiptRecord.Order = Order;
	ReceiptRecord.RouteSegment = RouteSegment;
	ReceiptRecord.Assignment = Assignment;
	ReceiptRecord.Quantity = 1;

	If Status = Enums.OrderStatus.Delivered Or Status = Enums.OrderStatus.Returned Then

		ClosingTime = ?(Status = Enums.OrderStatus.Delivered, DeliveryTime, ReturnTime);

		If Not ValueIsFilled(ClosingTime) Then
			ReportError("The closing time of the waybill is empty.", "Status", Cancel);
			Return;
		EndIf;

		ExpenseRecord = RegisterRecords.ShipmentStatusByPoint.AddExpense();
		ExpenseRecord.Period = ClosingTime;
		ExpenseRecord.Order = Order;
		ExpenseRecord.RouteSegment = RouteSegment;
		ExpenseRecord.Assignment = Assignment;
		ExpenseRecord.Quantity = 1;
	EndIf;

EndProcedure

Procedure ReportError(MessageText, FieldName, Cancel)

	ErrorMessage = New UserMessage;
	ErrorMessage.Text = MessageText;
	ErrorMessage.Field = FieldName;
	ErrorMessage.SetData(ThisObject);
	ErrorMessage.Message();
	Cancel = True;

EndProcedure

Procedure ValidateDriverOwnership(Cancel)

	If IsInRole(Metadata.Roles.Driver)
		And Not IsInRole(Metadata.Roles.Dispatcher)
		And Not IsInRole(Metadata.Roles.Director)
		And ValueIsFilled(Assignment) Then

		If Assignment.DeliveryStaff.UserName <> UserName() Then
			ReportError("You can only update your own waybills.", "Assignment", Cancel);
		EndIf;
	EndIf;

EndProcedure

Procedure FillAutomaticTimes()

	If Status = Enums.OrderStatus.InTransit And Not ValueIsFilled(PickupTime) Then
		PickupTime = CurrentSessionDate();
	EndIf;

	If Status = Enums.OrderStatus.Delivered And Not ValueIsFilled(DeliveryTime) Then
		DeliveryTime = CurrentSessionDate();
	EndIf;

	If Status = Enums.OrderStatus.Returned And Not ValueIsFilled(ReturnTime) Then
		ReturnTime = CurrentSessionDate();
	EndIf;

EndProcedure