Procedure BeforeWrite(Cancel, Replacing)

	If DataExchange.Load Then
		Return;
	EndIf;

	// Validate each record of the set (usually one record when written from the form).
	For Each Record In ThisObject Do

		If Record.WeightFrom < 0 Or Record.DistanceFrom < 0 Then
			ReportRateError("Lower bounds must not be negative.", Cancel);
		EndIf;

		If Record.WeightFrom >= Record.WeightTo Or Record.DistanceFrom >= Record.DistanceTo Then
			ReportRateError("Each range must satisfy From < To.", Cancel);
		EndIf;

		If Record.UnitRate <= 0 Then
			ReportRateError("UnitRate must be greater than 0.", Cancel);
		EndIf;

		If Not Cancel Then
			OverlapCount = FreightRates.CountOverlappingTiers(Record.Period, Record.TierCode,
				Record.WeightFrom, Record.WeightTo, Record.DistanceFrom, Record.DistanceTo);
			If OverlapCount > 0 Then
				ReportRateError("Tier " + Record.TierCode + " overlaps " + OverlapCount
					+ " other tier(s) in the same effective period.", Cancel);
			EndIf;
		EndIf;

	EndDo;

EndProcedure

Procedure ReportRateError(MessageText, Cancel)

	Message = New UserMessage;
	Message.Text = MessageText;
	Message.Message();
	Cancel = True;

EndProcedure