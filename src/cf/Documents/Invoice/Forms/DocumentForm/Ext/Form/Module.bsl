// Derived attribute shown on the form; TotalAmount is a form attribute (Number(15,2)).
&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)

	UpdateTotalAmount();

EndProcedure

&AtServer
Procedure UpdateTotalAmount()

	TotalAmount = InvoiceServices.GetOrdersTotal(Object.Orders.Unload().UnloadColumn("Order"));

EndProcedure

&AtClient
Procedure OrdersOnChange(Item)

	UpdateTotalAmount();

EndProcedure

// Command: register the customer's payment (Status and CompletedTime are set by BeforeWrite).
&AtClient
Procedure RegisterPayment(Command)

	RegisterPaymentAtServer();
	Write();

EndProcedure

&AtServer
Procedure RegisterPaymentAtServer()

	If Object.Status = Enums.InvoiceStatus.Unpaid Then
		Object.Status = Enums.InvoiceStatus.Paid;
	EndIf;

EndProcedure

// Recalculate the derived total after a row is edited.
&AtClient
Procedure OrdersOnEditEnd(Item, NewRow, CancelEdit)

	If Not CancelEdit Then
		UpdateTotalAmount();
	EndIf;

EndProcedure

// Recalculate the derived total after a row is deleted.
&AtClient
Procedure OrdersAfterDeleteRow(Item)

	UpdateTotalAmount();

EndProcedure

// Command: print the Goods Receipt Note of the saved order.
&AtClient
Procedure PrintShippingInvoice(Command)

    If Object.Ref.IsEmpty() Or Modified Then
        ShowMessageBox(, "Save the invoice before printing.");
        Return;
    EndIf;

    PrintForm = PrintShippingInvoiceAtServer(Object.Ref);
    PrintForm.Show("Shipping Invoice " + Object.Number);

EndProcedure

&AtServer
Function PrintShippingInvoiceAtServer(InvoiceRef)

    Return PrintForms.GenerateShippingInvoice(InvoiceRef);

EndFunction
