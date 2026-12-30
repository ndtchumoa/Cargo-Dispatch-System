&AtClient
Procedure AddSegment(Command)

	OpenNewSegmentForm();

EndProcedure

&AtClient
Procedure RefreshSegments(Command)

	Items.Segments.Refresh();
	RefreshTotals();

EndProcedure

&AtClient
Procedure SegmentsBeforeAddRow(Item, Cancel, Clone, Parent, Folder, Parameter)

	Cancel = True;

	If Clone Then
		ShowMessageBox(, "Không hỗ trợ sao chép chặng. Hãy dùng 'Add segment'.");
		Return;
	EndIf;

	OpenNewSegmentForm();

EndProcedure

&AtClient
Procedure OpenNewSegmentForm()

	If Object.Ref.IsEmpty() Then
		ShowMessageBox(, "Hãy ghi tuyến trước khi thêm chặng.");
		Return;
	EndIf;

	Defaults = GetNextSegmentDefaults(Object.Ref);

	FillingValues = New Structure("Owner, SequenceNumber, StartPoint",
		Object.Ref, Defaults.NextNumber, Defaults.StartPoint);
	OpenForm("Catalog.RouteSegment.ObjectForm",
		New Structure("FillingValues", FillingValues), ThisObject);

EndProcedure

&AtServerNoContext
Function GetNextSegmentDefaults(Route)

	Result = New Structure("NextNumber, StartPoint", 1, Catalogs.TransshipmentPoint.EmptyRef());

	LastSegmentQuery = New Query;
	LastSegmentQuery.Text =
	"SELECT TOP 1
	|	RouteSegment.SequenceNumber AS LastNumber,
	|	RouteSegment.EndPoint AS LastEndPoint
	|FROM
	|	Catalog.RouteSegment AS RouteSegment
	|WHERE
	|	RouteSegment.Owner = &Route
	|	AND NOT RouteSegment.DeletionMark
	|ORDER BY
	|	RouteSegment.SequenceNumber DESC";
	LastSegmentQuery.SetParameter("Route", Route);

	Selection = LastSegmentQuery.Execute().Select();
	If Selection.Next() Then
		Result.NextNumber = Selection.LastNumber + 1;
		Result.StartPoint = Selection.LastEndPoint;
	EndIf;

	Return Result;

EndFunction

&AtServer
Procedure ApplySegmentFilter()

	FilterItems = Segments.SettingsComposer.FixedSettings.Filter;
	FilterItems.Items.Clear();

	OwnerFilter = FilterItems.Items.Add(Type("DataCompositionFilterItem"));
	OwnerFilter.LeftValue = New DataCompositionField("Owner");
	OwnerFilter.ComparisonType = DataCompositionComparisonType.Equal;
	OwnerFilter.RightValue = Object.Ref;
	OwnerFilter.Use = True;

	DeletionFilter = FilterItems.Items.Add(Type("DataCompositionFilterItem"));
	DeletionFilter.LeftValue = New DataCompositionField("DeletionMark");
	DeletionFilter.ComparisonType = DataCompositionComparisonType.Equal;
	DeletionFilter.RightValue = False;
	DeletionFilter.Use = True;

EndProcedure

&AtServer
Procedure RefreshTotals()

	TotalLength = 0;
	SegmentCount = 0;

	If Object.Ref.IsEmpty() Then
		Return;
	EndIf;

	TotalsQuery = New Query;
	TotalsQuery.Text =
	"SELECT
	|	ISNULL(SUM(RouteSegment.Length), 0) AS LengthSum,
	|	COUNT(RouteSegment.Ref) AS ItemCount
	|FROM
	|	Catalog.RouteSegment AS RouteSegment
	|WHERE
	|	RouteSegment.Owner = &Route
	|	AND NOT RouteSegment.DeletionMark";
	TotalsQuery.SetParameter("Route", Object.Ref);

	Selection = TotalsQuery.Execute().Select();
	If Selection.Next() Then
		TotalLength = Selection.LengthSum;
		SegmentCount = Selection.ItemCount;
	EndIf;

EndProcedure

&AtServer
Procedure UpdateSegmentsAvailability()

	Items.SegmentsGroup.Enabled = Not Object.Ref.IsEmpty();

EndProcedure

&AtServer
Procedure RefreshSegmentsArea()

	ApplySegmentFilter();
	RefreshTotals();
	UpdateSegmentsAvailability();

EndProcedure

&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)

	RefreshSegmentsArea();

EndProcedure

&AtServer
Procedure OnReadAtServer(CurrentObject)

	RefreshSegmentsArea();

EndProcedure

&AtServer
Procedure AfterWriteAtServer(CurrentObject, WriteParameters)

	RefreshSegmentsArea();

EndProcedure

&AtClient
Procedure NotificationProcessing(EventName, Parameter, Source)

	If EventName = "Write_RouteSegment" Then
		Items.Segments.Refresh();
		RefreshTotals();
	EndIf;

EndProcedure