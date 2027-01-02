Procedure BeforeWrite(Cancel)

	If DataExchange.Load Then
		Return;
	EndIf;

	If IsNew() Or Owner <> Ref.Owner Or StartPoint <> Ref.StartPoint
		Or EndPoint <> Ref.EndPoint Or SequenceNumber <> Ref.SequenceNumber
		Or Length <> Ref.Length Or DeletionMark <> Ref.DeletionMark Then
		CheckAssignedRoutes(Cancel);
		If Cancel Then
			Return;
		EndIf;
	EndIf;

	If DeletionMark Then
		If Not IsNew() And Not Ref.DeletionMark Then
			CheckDeletionAllowed(Cancel);
		EndIf;
		Return;
	EndIf;

	If Not ValueIsFilled(Owner)
		Or Not ValueIsFilled(StartPoint)
		Or Not ValueIsFilled(EndPoint) Then
		ReportError("Tuyến, điểm bắt đầu và điểm kết thúc là bắt buộc.", Cancel);
		Return;
	EndIf;

	If StartPoint = EndPoint Then
		ReportError("Điểm bắt đầu và điểm kết thúc của chặng phải khác nhau.", Cancel);
		Return;
	EndIf;

	If SequenceNumber < 1 Then
		ReportError("Số thứ tự chặng phải lớn hơn hoặc bằng 1.", Cancel);
		Return;
	EndIf;
	If Length <= 0 Then
		ReportError("Chiều dài chặng phải lớn hơn 0.", Cancel);
		Return;
	EndIf;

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

		If Selection.SequenceNumber = SequenceNumber Then
			ReportError("Số thứ tự chặng đã tồn tại trong tuyến này.", Cancel);

		ElsIf Selection.SequenceNumber = SequenceNumber - 1
			And Selection.EndPoint <> StartPoint Then
			ReportError("Điểm bắt đầu phải trùng điểm kết thúc của chặng trước.", Cancel);

		ElsIf Selection.SequenceNumber = SequenceNumber + 1
			And Selection.StartPoint <> EndPoint Then
			ReportError("Điểm kết thúc phải trùng điểm bắt đầu của chặng sau.", Cancel);
		EndIf;

	EndDo;

EndProcedure

Procedure ReportError(ErrorText, Cancel)

	ErrorMessage = New UserMessage;
	ErrorMessage.Text = ErrorText;
	ErrorMessage.Message();
	Cancel = True;

EndProcedure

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
// An owner change affects both routes. Posting takes a shared lock on the same route.
Procedure CheckAssignedRoutes(Cancel)

	Routes = New Array;
	If ValueIsFilled(Owner) Then
		Routes.Add(Owner);
	EndIf;
	If Not IsNew() And Owner <> Ref.Owner Then
		Routes.Add(Ref.Owner);
	EndIf;
	If Routes.Count() = 0 Then
		Return;
	EndIf;

	Locks = New DataLock;
	For Each RouteRef In Routes Do
		RouteLock = Locks.Add("Catalog.Route");
		RouteLock.SetValue("Ref", RouteRef);
		RouteLock.Mode = DataLockMode.Exclusive;
	EndDo;
	Locks.Lock();

	If HasOpenAssignments(Routes) Then
		ReportError("Không thể sửa chặng khi tuyến còn phiếu phân công đang mở.", Cancel);
	EndIf;

EndProcedure

// Catalog editors need only a yes/no answer, even without access to dispatch records.
Function HasOpenAssignments(Routes)

	PreviousMode = PrivilegedMode();
	SetPrivilegedMode(True);
	Try
		Query = New Query;
		Query.Text =
		"SELECT
		|	Assignments.Ref AS Ref
		|FROM
		|	Document.Assignment AS Assignments
		|WHERE
		|	Assignments.Posted = TRUE
		|	AND Assignments.RouteSegment.Owner IN (&Routes)
		|	AND Assignments.Vehicle IN
		|		(SELECT States.Vehicle FROM InformationRegister.VehicleOperationalStatus AS States
		|		WHERE States.State = &InTransit)";
		Query.SetParameter("Routes", Routes);
		Query.SetParameter("InTransit", Enums.VehicleStatus.InTransit);
		Selection = Query.Execute().Select();
		Found = False;
		While Selection.Next() Do
			If DispatchRules.IsAssignmentOpen(Selection.Ref) Then
				Found = True;
				Break;
			EndIf;
		EndDo;
	Except
		SetPrivilegedMode(PreviousMode);
		Raise;
	EndTry;
	SetPrivilegedMode(PreviousMode);
	Return Found;

EndFunction
