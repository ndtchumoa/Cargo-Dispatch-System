Procedure BeforeWrite(Cancel)

	If DataExchange.Load Or DeletionMark Then
		Return;
	EndIf;

	Email = Lower(TrimAll(Email));

	If IsBlankString(Email) Then
		Return;
	EndIf;   
	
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

	If Not DuplicateQuery.Execute().IsEmpty() Then
		ErrorMessage = New UserMessage;
		ErrorMessage.Text = "Email đã tồn tại trong danh mục khách hàng.";
		ErrorMessage.SetData(ThisObject);
		ErrorMessage.Field = "Email";
		ErrorMessage.Message();
		Cancel = True;
	EndIf;

EndProcedure