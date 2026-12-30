// Default a newly created vehicle to Active status
Procedure OnCreate(Cancel)

	// Enums (not "Enumerations") is the correct global manager in BSL
	If Not ValueIsFilled(Status) Then
		Status = Enums.VehicleStatus.Active;
	EndIf;

EndProcedure              

// Normalize the license plate so that "29c-123.45 " and "29C-123.45" are the same value
Procedure BeforeWrite(Cancel)

	// Skip checks for data exchange and bulk loading
	If DataExchange.Load Then
		Return;
	EndIf;

	// Trim spaces and upper-case: O(L) for a code of length L, O(1) extra space
	Code = Upper(TrimAll(Code));

EndProcedure