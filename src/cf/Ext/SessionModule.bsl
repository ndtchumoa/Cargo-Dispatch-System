// Resolves the delivery staff record of the current infobase user.
// RequiredParameters is Undefined at startup or an array of parameter names.
// Complexity: O(1) query.
Procedure SessionParametersSetting(RequiredParameters)

	If RequiredParameters <> Undefined And RequiredParameters.Find("CurrentStaff") = Undefined Then
		Return;
	EndIf;

	// The catalog may be unreadable for the user; resolve under privileged mode.
	SetPrivilegedMode(True);

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	Staff.Ref AS Ref
	|FROM
	|	Catalog.DeliveryStaff AS Staff
	|WHERE
	|	Staff.UserName = &UserName
	|	AND Staff.DeletionMark = FALSE";
	Query.SetParameter("UserName", InfoBaseUsers.CurrentUser().Name);

	Selection = Query.Execute().Select();
	If Selection.Next() Then
		SessionParameters.CurrentStaff = Selection.Ref;
	Else
		SessionParameters.CurrentStaff = Catalogs.DeliveryStaff.EmptyRef();
	EndIf;

EndProcedure