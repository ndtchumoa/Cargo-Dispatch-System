Procedure BeforeWrite(Cancel)

	If DataExchange.Load Then
		Return;
	EndIf;

	If IsBlankString(Email) Then
		Return;
	EndIf;

	query = New Query;
	query.Text =
	"SELECT TOP 1
	|	Customer.Ref AS Ref
	|FROM
	|	Catalog.Customer AS Customer
	|WHERE
	|	Customer.Email = &email
	|	AND Customer.Ref <> &currentRef
	|	AND NOT Customer.DeletionMark";
	query.SetParameter("email", Email);
	query.SetParameter("currentRef", Ref);

	If Not query.Execute().IsEmpty() Then
		errorMessage = New UserMessage;
		errorMessage.Text = "Email đã tồn tại trong danh mục khách hàng.";
		errorMessage.Message();
		Cancel = True;
	EndIf;

EndProcedure