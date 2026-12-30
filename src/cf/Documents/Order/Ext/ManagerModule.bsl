// Replaces the spreadsheet contents with one page per selected order.
Procedure Print(Spreadsheet, Ref) Export
	//{{_PRINT_WIZARD(Print)
	Template = Documents.Order.GetTemplate("Print");
	Query = New Query;
	Query.Text =
	"SELECT
	|	Order.Comment,
	|	Order.Date,
	|	Order.DeclaredValue,
	|	Order.Invoice,
	|	Order.Number,
	|	Order.Recipient,
	|	Order.Route,
	|	Order.Sender,
	|	Order.ShippingFee,
	|	Order.Status,
	|	Order.Weight
	|FROM
	|	Document.Order AS Order
	|WHERE
	|	Order.Ref IN (&Ref)";
	Query.Parameters.Insert("Ref", Ref);
	Selection = Query.Execute().Select();

	AreaCaption = Template.GetArea("Caption");
	Header = Template.GetArea("Header");
	Spreadsheet.Clear();

	InsertPageBreak = False;
	While Selection.Next() Do
		If InsertPageBreak Then
			Spreadsheet.PutHorizontalPageBreak();
		EndIf;

		Spreadsheet.Put(AreaCaption);

		Header.Parameters.Fill(Selection);
		Spreadsheet.Put(Header, Selection.Level());

		InsertPageBreak = True;
	EndDo;
	//}}
EndProcedure
