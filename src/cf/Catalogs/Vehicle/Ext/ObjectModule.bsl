Procedure OnCreate(Cancel)

	If Not ValueIsFilled(Status) Then
		Status = Enums.VehicleStatus.Active;
	EndIf;

EndProcedure              

Procedure BeforeWrite(Cancel)

	If DataExchange.Load Then
		Return;
	EndIf;

	Code = Upper(TrimAll(Code));

EndProcedure