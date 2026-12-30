// Enforce email uniqueness among non-deleted customers (Object module)
Procedure BeforeWrite(Cancel)

	// Skip checks for data exchange and for items being marked for deletion
	If DataExchange.Load Or DeletionMark Then
		Return;
	EndIf;

	// Normalize the email (trim spaces, lower case) so uniqueness is case-insensitive
	Email = Lower(TrimAll(Email));

	// Skip the check when the email is empty (field is optional)
	If IsBlankString(Email) Then
		Return;
	EndIf;   
	
	// TOP 1 stops at the first duplicate found
	DuplicateQuery = New Query;
	DuplicateQuery.Text =
	"SELECT TOP 1
	|	Customer.Ref AS Ref
	|FROM
	|	Catalog.Customer AS Customer
	|WHERE
	|	Customer.Email = &Email
	|	AND Customer.Ref <> &CurrentRef
	|	AND NOT Customer.DeletionMark";
	DuplicateQuery.SetParameter("Email", Email);
	DuplicateQuery.SetParameter("CurrentRef", Ref);

	// Report a user-facing error bound to the Email field and abort the write
	If Not DuplicateQuery.Execute().IsEmpty() Then
		ErrorMessage = New UserMessage;
		ErrorMessage.Text = "Email đã tồn tại trong danh mục khách hàng.";
		ErrorMessage.SetData(ThisObject);
		ErrorMessage.Field = "Email";
		ErrorMessage.Message();
		Cancel = True;
	EndIf;

EndProcedure