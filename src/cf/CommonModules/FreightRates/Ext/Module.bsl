// Returns the total length of all non-deleted segments of the route (0 if none).
// Complexity: O(S) time over S segments of the route; O(1) extra space.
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

// Returns an array of text descriptions of structural problems of the route.
// An empty array means the route is structurally valid.
// Complexity: O(S) for the aggregate query plus O(S) for the self-join on
// (Owner, SequenceNumber) which is index-assisted; O(1) extra space besides Issues.
Function GetRouteIntegrityIssues(Route) Export

	Issues = New Array;

	// Step 1: aggregate checks (count, contiguity of SequenceNumber, lengths, loops).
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

	// Edge case: route without segments - no further checks are meaningful.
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

	// Step 2: continuity - EndPoint of segment i must equal StartPoint of segment i+1.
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

// BR-03: validate shared tariff inputs before comparison or query execution.
Function RateInputError(Weight, OnDate)

	If TypeOf(Weight) <> Type("Number") Or Weight <= 0 Then
		Return "Enter a positive shipment weight in kilograms.";
	EndIf;
	If TypeOf(OnDate) <> Type("Date") Or Not ValueIsFilled(OnDate) Then
		Return "Enter a valid freight rate date.";
	EndIf;
	Return "";

EndFunction

// Finds the unique tariff for positive Weight (kg) and Distance (km) at OnDate (Date).
// Returns a Structure: Found (Boolean), UnitRate (Number), ErrorText (String).
// One query returns at most two matches. The second match proves ambiguity.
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

	// Edge case: no tier covers the point -> gap in the rate table.
	If Not Selection.Next() Then
		Result.ErrorText = "No freight rate is defined for weight " + Weight
			+ " kg and distance " + Distance + " km on " + Format(OnDate, "DF=yyyy-MM-dd") + ".";
		Return Result;
	EndIf;

	// Edge case: more than one tier matches -> overlapping tiers (data defect).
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

// Computes the shipping fee: Round(Weight * Distance * UnitRate, 0).
// Returns Structure: Success, Distance, UnitRate, Fee, ErrorText.
// Route is a CatalogRef.Route, Weight is a Number in kg, OnDate is the effective Date.
// BR-03: one distance aggregate and one tariff query. Order validates route continuity separately.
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

// Counts tiers (other than TierCode) whose rectangle overlaps the given one
// among the rates effective on the given period.
// Overlap of half-open rectangles: A.from < B.to AND B.from < A.to on both axes.
// Complexity: O(T).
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