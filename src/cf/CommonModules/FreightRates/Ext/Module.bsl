// Returns the total kilometres of undeleted segments, or zero for an empty route.
Function GetRouteDistance(Route) Export

	Query = New Query;
	Query.Text =
	"SELECT
	|	ISNULL(SUM(Segments.Length), 0) AS Distance
	|FROM
	|	Catalog.RouteSegment AS Segments
	|WHERE
	|	Segments.Owner = &Route
	|	AND Segments.DeletionMark = FALSE";
	Query.SetParameter("Route", Route);

	Selection = Query.Execute().Select();
	If Selection.Next() Then
		Return Selection.Distance;
	EndIf;

	Return 0;

EndFunction

// Returns structural errors in route sequence, continuity and segment lengths.
Function GetRouteIntegrityIssues(Route) Export

	Issues = New Array;

	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(*) AS SegmentCount,
	|	COUNT(DISTINCT Segments.SequenceNumber) AS DistinctSequences,
	|	ISNULL(MIN(Segments.SequenceNumber), 0) AS MinSequence,
	|	ISNULL(MAX(Segments.SequenceNumber), 0) AS MaxSequence,
	|	ISNULL(MIN(Segments.Length), 0) AS MinLength,
	|	ISNULL(SUM(CASE WHEN Segments.StartPoint = Segments.EndPoint THEN 1 ELSE 0 END), 0) AS LoopCount
	|FROM
	|	Catalog.RouteSegment AS Segments
	|WHERE
	|	Segments.Owner = &Route
	|	AND Segments.DeletionMark = FALSE";
	Query.SetParameter("Route", Route);

	Selection = Query.Execute().Select();
	Selection.Next();

	If Selection.SegmentCount = 0 Then
		Issues.Add("The route has no segments.");
		Return Issues;
	EndIf;

	If Selection.DistinctSequences <> Selection.SegmentCount Then
		Issues.Add("The route contains duplicate SequenceNumber values.");
	EndIf;

	If Selection.MinSequence <> 1 Or Selection.MaxSequence <> Selection.SegmentCount Then
		Issues.Add("SequenceNumber values must be consecutive, starting from 1.");
	EndIf;

	If Selection.MinLength <= 0 Then
		Issues.Add("Every segment must have Length greater than 0.");
	EndIf;

	If Selection.LoopCount > 0 Then
		Issues.Add("A segment must not start and end at the same transshipment point.");
	EndIf;

	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(*) AS BrokenLinks
	|FROM
	|	Catalog.RouteSegment AS PrevSegment
	|		INNER JOIN Catalog.RouteSegment AS NextSegment
	|		ON PrevSegment.Owner = NextSegment.Owner
	|			AND NextSegment.SequenceNumber = PrevSegment.SequenceNumber + 1
	|WHERE
	|	PrevSegment.Owner = &Route
	|	AND PrevSegment.DeletionMark = FALSE
	|	AND NextSegment.DeletionMark = FALSE
	|	AND PrevSegment.EndPoint <> NextSegment.StartPoint";
	Query.SetParameter("Route", Route);

	Selection = Query.Execute().Select();
	If Selection.Next() And Selection.BrokenLinks > 0 Then
		Issues.Add("The route is not continuous: EndPoint of a segment differs from StartPoint of the next one.");
	EndIf;

	Return Issues;

EndFunction

Function RateInputError(Weight, OnDate)

	If TypeOf(Weight) <> Type("Number") Or Weight <= 0 Then
		Return "Enter a positive shipment weight in kilograms.";
	EndIf;
	If TypeOf(OnDate) <> Type("Date") Or Not ValueIsFilled(OnDate) Then
		Return "Enter a valid freight rate date.";
	EndIf;
	Return "";

EndFunction

// Looks up one effective rate for kg and km. Check Found before using UnitRate.
Function FindUnitRate(Weight, Distance, OnDate) Export

	Result = New Structure("Found, UnitRate, ErrorText", False, 0, "");

	Result.ErrorText = RateInputError(Weight, OnDate);
	If Result.ErrorText <> "" Then
		Return Result;
	EndIf;
	If TypeOf(Distance) <> Type("Number") Or Distance <= 0 Then
		Result.ErrorText = "Enter a positive route distance in kilometres.";
		Return Result;
	EndIf;

	Query = New Query;
	// A second match means the rate is ambiguous.
	Query.Text =
	"SELECT TOP 2
	|	Rates.UnitRate AS UnitRate
	|FROM
	|	InformationRegister.FreightRateTable.SliceLast(&OnDate) AS Rates
	|WHERE
	|	Rates.WeightFrom <= &Weight
	|	AND Rates.WeightTo > &Weight
	|	AND Rates.DistanceFrom <= &Distance
	|	AND Rates.DistanceTo > &Distance";
	Query.SetParameter("OnDate", OnDate);
	Query.SetParameter("Weight", Weight);
	Query.SetParameter("Distance", Distance);

	Selection = Query.Execute().Select();

	If Not Selection.Next() Then
		Result.ErrorText = "No freight rate is defined for weight " + Weight
			+ " kg and distance " + Distance + " km on " + Format(OnDate, "DF=yyyy-MM-dd") + ".";
		Return Result;
	EndIf;

	UnitRate = Selection.UnitRate;
	If Selection.Next() Then
		Result.ErrorText = "The freight rate table is ambiguous: several tiers match this order.";
		Return Result;
	EndIf;

	If UnitRate <= 0 Then
		Result.ErrorText = "The matching freight rate must be positive. Check the rate table.";
		Return Result;
	EndIf;
	Result.Found = True;
	Result.UnitRate = UnitRate;
	Return Result;

EndFunction

// Returns the rounded fee for a route and weight in kg on the order date. Check Success and ErrorText before saving.
Function CalculateShippingFee(Route, Weight, OnDate) Export

	Result = New Structure("Success, Distance, UnitRate, Fee, ErrorText", False, 0, 0, 0, "");

	If TypeOf(Route) <> Type("CatalogRef.Route") Or Not ValueIsFilled(Route) Then
		Result.ErrorText = "Select a route to calculate the shipping fee.";
		Return Result;
	EndIf;
	Result.ErrorText = RateInputError(Weight, OnDate);
	If Result.ErrorText <> "" Then
		Return Result;
	EndIf;

	Result.Distance = GetRouteDistance(Route);
	If Result.Distance <= 0 Then
		Result.ErrorText = "The route has zero total length.";
		Return Result;
	EndIf;

	RateInfo = FindUnitRate(Weight, Result.Distance, OnDate);
	If Not RateInfo.Found Then
		Result.ErrorText = RateInfo.ErrorText;
		Return Result;
	EndIf;

	Result.UnitRate = RateInfo.UnitRate;
	Result.Fee = Round(Weight * Result.Distance * Result.UnitRate, 0);
	Result.Success = True;
	Return Result;

EndFunction

// Counts overlapping weight and distance ranges in the same period, excluding the edited tier.
Function CountOverlappingTiers(Period, TierCode, WeightFrom, WeightTo, DistanceFrom, DistanceTo) Export

	Query = New Query;
	Query.Text =
	"SELECT
	|	COUNT(*) AS OverlapCount
	|FROM
	|	InformationRegister.FreightRateTable.SliceLast(&OnDate) AS Rates
	|WHERE
	|	Rates.TierCode <> &TierCode
	|	AND Rates.WeightFrom < &WeightTo
	|	AND Rates.WeightTo > &WeightFrom
	|	AND Rates.DistanceFrom < &DistanceTo
	|	AND Rates.DistanceTo > &DistanceFrom";
	Query.SetParameter("OnDate", EndOfDay(Period));
	Query.SetParameter("TierCode", TierCode);
	Query.SetParameter("WeightFrom", WeightFrom);
	Query.SetParameter("WeightTo", WeightTo);
	Query.SetParameter("DistanceFrom", DistanceFrom);
	Query.SetParameter("DistanceTo", DistanceTo);

	Selection = Query.Execute().Select();
	Selection.Next();
	Return Selection.OverlapCount;

EndFunction