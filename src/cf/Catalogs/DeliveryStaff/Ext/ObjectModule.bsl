// Enforce email uniqueness among non-deleted customers
Procedure BeforeWrite(Cancel)

	If DataExchange.Load Then
		Return;
	EndIf;

	// Skip the check when the email is empty (field is optional)
	If IsBlankString(Email) Then
		Return;
	EndIf;

	// Query is index-friendly if Email is indexed: O(log n) per write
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

	// Report a user-facing error and abort the write on duplicates
	If Not query.Execute().IsEmpty() Then
		errorMessage = New UserMessage;
		errorMessage.Text = "Email đã tồn tại trong danh mục khách hàng.";
		errorMessage.Message();
		Cancel = True;
	EndIf;

EndProcedure