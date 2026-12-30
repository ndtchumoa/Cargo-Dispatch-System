// Totals freight and declared value for an array of order references, including unsaved invoice selections.
Function GetOrdersTotal(OrderArray) Export

	If OrderArray.Count() = 0 Then
		Return 0;
	EndIf;

	Query = New Query;
	Query.Text =
	"SELECT
	|	ISNULL(SUM(Orders.ShippingFee + Orders.DeclaredValue), 0) AS Total
	|FROM
	|	Document.Order AS Orders
	|WHERE
	|	Orders.Ref IN (&Orders)";
	Query.SetParameter("Orders", OrderArray);

	Selection = Query.Execute().Select();
	Selection.Next();
	Return Selection.Total;

EndFunction