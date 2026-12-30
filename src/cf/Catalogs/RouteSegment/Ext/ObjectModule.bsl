// Validate mandatory fields, numeric rules and continuity within the owning route
Procedure BeforeWrite(Cancel)

	// Skip checks during data exchange
	If DataExchange.Load Then
		Return;
	EndIf;

	// When the item is being marked for deletion, only the last segment of a route may be deleted
	If DeletionMark Then
		If Not IsNew() And Not Ref.DeletionMark Then
			CheckDeletionAllowed(Cancel);
		EndIf;
		Return;
	EndIf;

	// Mandatory fields
	If Not ValueIsFilled(Owner)
		Or Not ValueIsFilled(StartPoint)
		Or Not ValueIsFilled(EndPoint) Then
		ReportError("Tuyến, điểm bắt đầu và điểm kết thúc là bắt buộc.", Cancel);
		Return;
	EndIf;

	// A segment must connect two different points
	If StartPoint = EndPoint Then
		ReportError("Điểm bắt đầu và điểm kết thúc của chặng phải khác nhau.", Cancel);
		Return;
	EndIf;

	// Numeric rules: positive sequence number and positive length
	If SequenceNumber < 1 Then
		ReportError("Số thứ tự chặng phải lớn hơn hoặc bằng 1.", Cancel);
		Return;
	EndIf;
	If Length <= 0 Then
		ReportError("Chiều dài chặng phải lớn hơn 0.", Cancel);
		Return;
	EndIf;

	// Fetch only neighbouring segments of the same route
	Query = New Query;
	Query.Text =
	"SELECT
	|	RouteSegment.SequenceNumber AS SequenceNumber,
	|	RouteSegment.StartPoint AS StartPoint,
	|	RouteSegment.EndPoint AS EndPoint
	|FROM
	|	Catalog.RouteSegment AS RouteSegment
	|WHERE
	|	RouteSegment.Owner = &Owner
	|	AND RouteSegment.Ref <> &CurrentRef
	|	AND NOT RouteSegment.DeletionMark
	|	AND RouteSegment.SequenceNumber IN (&CurrentNumber, &PreviousNumber, &NextNumber)";
	Query.SetParameter("Owner", Owner);
	Query.SetParameter("CurrentRef", Ref);
	Query.SetParameter("CurrentNumber", SequenceNumber);
	Query.SetParameter("PreviousNumber", SequenceNumber - 1);
	Query.SetParameter("NextNumber", SequenceNumber + 1);

	Selection = Query.Execute().Select();
	While Selection.Next() Do

		// Duplicate sequence number inside the same route
		If Selection.SequenceNumber = SequenceNumber Then
			ReportError("Số thứ tự chặng đã tồn tại trong tuyến này.", Cancel);

		// Previous segment must end where this one starts
		ElsIf Selection.SequenceNumber = SequenceNumber - 1
			And Selection.EndPoint <> StartPoint Then
			ReportError("Điểm bắt đầu phải trùng điểm kết thúc của chặng trước.", Cancel);

		// Next segment must start where this one ends
		ElsIf Selection.SequenceNumber = SequenceNumber + 1
			And Selection.StartPoint <> EndPoint Then
			ReportError("Điểm kết thúc phải trùng điểm bắt đầu của chặng sau.", Cancel);
		EndIf;

	EndDo;

EndProcedure

// Helper: emit a user message and cancel the write
Procedure ReportError(ErrorText, Cancel)

	ErrorMessage = New UserMessage;
	ErrorMessage.Text = ErrorText;
	ErrorMessage.Message();
	Cancel = True;

EndProcedure

// Block deletion of a segment that is followed by other active segments of the same route
Procedure CheckDeletionAllowed(Cancel)

	Query = New Query;
	Query.Text =
	"SELECT TOP 1
	|	RouteSegment.Ref AS Ref
	|FROM
	|	Catalog.RouteSegment AS RouteSegment
	|WHERE
	|	RouteSegment.Owner = &Owner
	|	AND RouteSegment.Ref <> &CurrentRef
	|	AND NOT RouteSegment.DeletionMark
	|	AND RouteSegment.SequenceNumber > &CurrentNumber";
	Query.SetParameter("Owner", Owner);
	Query.SetParameter("CurrentRef", Ref);
	Query.SetParameter("CurrentNumber", SequenceNumber);

	If Not Query.Execute().IsEmpty() Then
		ReportError("Chỉ được xóa chặng cuối cùng của tuyến.", Cancel);
	EndIf;

EndProcedure