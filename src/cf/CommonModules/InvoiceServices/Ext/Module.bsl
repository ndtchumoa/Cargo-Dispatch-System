// Derived attribute: sum of ShippingFee + DeclaredValue for the given orders.
// Works for unsaved invoices because it takes the order list, not the invoice reference.
// Complexity: O(N) for N orders; one query.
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