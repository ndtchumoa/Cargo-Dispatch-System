// Re-applies the list filter after the user changes the status
&AtClient
Procedure FilterStatusOnChange(Item)

	ApplyListFilter();

EndProcedure

// Re-applies the list filter after the user changes the vehicle type
&AtClient
Procedure FilterVehicleTypeOnChange(Item)

	ApplyListFilter();

EndProcedure                                

// Rebuilds the list filter from the two filter fields; an empty field means "show all"
&AtServer
Procedure ApplyListFilter()

	// Remove the previous filter items so repeated calls do not stack conditions
	FilterItems = List.Filter.Items;
	FilterItems.Clear();

	// Condition 1: vehicle status
	If ValueIsFilled(FilterStatus) Then
		StatusItem = FilterItems.Add(Type("DataCompositionFilterItem"));
		StatusItem.LeftValue = New DataCompositionField("Status");
		StatusItem.ComparisonType = DataCompositionComparisonType.Equal;
		StatusItem.RightValue = FilterStatus;
		StatusItem.Use = True;
	EndIf;

	// Condition 2: vehicle type
	If ValueIsFilled(FilterVehicleType) Then
		TypeItem = FilterItems.Add(Type("DataCompositionFilterItem"));
		TypeItem.LeftValue = New DataCompositionField("VehicleType");
		TypeItem.ComparisonType = DataCompositionComparisonType.Equal;
		TypeItem.RightValue = FilterVehicleType;
		TypeItem.Use = True;
	EndIf;

EndProcedure