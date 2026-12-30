&AtClient
Procedure FilterStatusOnChange(Item)

	ApplyListFilter();

EndProcedure

&AtClient
Procedure FilterVehicleTypeOnChange(Item)

	ApplyListFilter();

EndProcedure                                

&AtServer
Procedure ApplyListFilter()

	FilterItems = List.Filter.Items;
	FilterItems.Clear();

	If ValueIsFilled(FilterStatus) Then
		StatusItem = FilterItems.Add(Type("DataCompositionFilterItem"));
		StatusItem.LeftValue = New DataCompositionField("Status");
		StatusItem.ComparisonType = DataCompositionComparisonType.Equal;
		StatusItem.RightValue = FilterStatus;
		StatusItem.Use = True;
	EndIf;

	If ValueIsFilled(FilterVehicleType) Then
		TypeItem = FilterItems.Add(Type("DataCompositionFilterItem"));
		TypeItem.LeftValue = New DataCompositionField("VehicleType");
		TypeItem.ComparisonType = DataCompositionComparisonType.Equal;
		TypeItem.RightValue = FilterVehicleType;
		TypeItem.Use = True;
	EndIf;

EndProcedure