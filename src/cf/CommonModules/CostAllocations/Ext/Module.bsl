Function NewAllocationTable()
    Result = New ValueTable;
    For Each FieldName In StrSplit("LineKey,Service,Project,UsageQuantity,Amount", ",") Do
        Result.Columns.Add(FieldName);
    EndDo;
    Return Result;
EndFunction

Function Calculate(Bill) Export
    If Bill.BillLines.Count() = 0 Then
        Raise "Hóa đơn cần ít nhất một dòng tiền.";
    EndIf;
    Result = NewAllocationTable();
    Keys = New Map;
    For Each Line In Bill.BillLines Do
        If Line.LineKey <= 0 Or Keys.Get(Line.LineKey) <> Undefined Then
            Raise "Mã dòng tiền không hợp lệ hoặc bị trùng.";
        EndIf;
        Keys.Insert(Line.LineKey, Line.AllocationMethod);
        If Not ValueIsFilled(Line.Service) Or Line.Amount <= 0 Then
            Raise "Kiểm tra dịch vụ và số tiền tại dòng " + String(Line.LineKey);
        EndIf;
        If Line.AllocationMethod = Enums.AllocationMethods.Direct Then
            If Not ValueIsFilled(Line.Project) Or ValueIsFilled(Line.SourceReference) Then
                Raise "Dòng trực tiếp cần dự án và để trống mã bảng đo.";
            EndIf;
            OutRow = Result.Add();
            OutRow.UsageQuantity = 0;
            FillPropertyValues(OutRow, Line, "LineKey,Service,Project,Amount");
            Continue;
        EndIf;
        If Line.AllocationMethod <> Enums.AllocationMethods.ByUsage
            Or ValueIsFilled(Line.Project) Or Not ValueIsFilled(TrimAll(Line.SourceReference)) Then
            Raise "Kiểm tra phương pháp, dự án và mã bảng đo tại dòng " + String(Line.LineKey);
        EndIf;

        Shares = New ValueTable;
        For Each FieldName In StrSplit("Project,ProjectCode,UsageQuantity,Units,Amount,Remainder", ",") Do
            Shares.Columns.Add(FieldName);
        EndDo;
        Seen = New Map;
        TotalUnits = 0;
        For Each Usage In Bill.UsageLines Do
            If Usage.LineKey <> Line.LineKey Then
                Continue;
            EndIf;
            If Not ValueIsFilled(Usage.Project) Or Usage.UsageQuantity <= 0
                Or Seen.Get(Usage.Project) <> Undefined Then
                Raise "Dự án bị thiếu, trùng hoặc lượng sử dụng không dương.";
            EndIf;
            Seen.Insert(Usage.Project, Usage);
            Part = Shares.Add();
            Part.Project = Usage.Project;
            Part.ProjectCode = Usage.Project.Code;
            Part.UsageQuantity = Usage.UsageQuantity;
            Part.Units = Usage.UsageQuantity * 1000;
            TotalUnits = TotalUnits + Part.Units;
        EndDo;
        CheckAllocationScope(Bill, Line, Seen);
        If TotalUnits = 0 Then
            Raise "Thiếu số đo tại dòng " + String(Line.LineKey);
        EndIf;
        Remaining = Line.Amount;
        For Each Part In Shares Do
            Product = Line.Amount * Part.Units;
            Part.Remainder = Product % TotalUnits;
            Part.Amount = (Product - Part.Remainder) / TotalUnits;
            Remaining = Remaining - Part.Amount;
        EndDo;
        Distributed = 0;
        Shares.Sort("Remainder Desc, ProjectCode Asc");
        For Each Part In Shares Do
            If Remaining > 0 Then
                Part.Amount = Part.Amount + 1;
                Remaining = Remaining - 1;
            EndIf;
            OutRow = Result.Add();
            FillPropertyValues(OutRow, Part, "Project,UsageQuantity,Amount");
            Distributed = Distributed + Part.Amount;
            OutRow.Service = Line.Service;
            OutRow.LineKey = Line.LineKey;
        EndDo;
        If Distributed <> Line.Amount Or Remaining <> 0 Then
            Raise "Tổng phân bổ không khớp số tiền dòng " + String(Line.LineKey);
        EndIf;
    EndDo;
    For Each Usage In Bill.UsageLines Do
        If Keys.Get(Usage.LineKey) <> Enums.AllocationMethods.ByUsage Then
            Raise "Dòng số đo phải thuộc một dòng tiền phân bổ theo mức sử dụng.";
        EndIf;
    EndDo;
    Return Result;
EndFunction

Procedure CheckAllocationScope(Bill, Line, Selected)
    SourceCode = Upper(TrimAll(Line.SourceReference));
    Q = New Query(
        "SELECT ALLOWED D.Ref AS UsageRef, D.Project AS Project, D.UsageQuantity AS Quantity,
        | D.SourceReference AS SourceCode
        |FROM Document.UsageSubmissions AS D
        |WHERE D.Status = &Confirmed AND D.Service = &Service AND D.ServiceMonth = &Month
        |ORDER BY D.Project.Code");
    Q.SetParameter("Confirmed", Enums.UsageSubmissionStatuses.Confirmed);
    Q.SetParameter("Service", Line.Service);
    Q.SetParameter("Month", BegOfMonth(Bill.ServiceMonth));

    Expected = New Map;
    Missing = New Array;
    Sources = Q.Execute().Select();
    While Sources.Next() Do
        If Upper(TrimAll(Sources.SourceCode)) <> SourceCode Then Continue; EndIf;
        Expected.Insert(Sources.Project, Sources.UsageRef);
        Usage = Selected.Get(Sources.Project);
        If Usage = Undefined Then
            Missing.Add(Sources.Project.Code);
        ElsIf Usage.SourceUsage <> Sources.UsageRef Or Usage.UsageQuantity <> Sources.Quantity Then
            Raise "Dòng " + String(Line.LineKey) + ": phiếu số đo không khớp bảng đo " + TrimAll(Line.SourceReference) + " của dự án " + Sources.Project.Code + ".";
        EndIf;
    EndDo;

    If Expected.Count() = 0 Then
        If MatchesHistoricalScope(Bill, Line, Selected) Then Return; EndIf;
        Raise "Dòng " + String(Line.LineKey) + ": không có phiếu số đo đã xác nhận cho bảng đo " + TrimAll(Line.SourceReference) + ".";
    EndIf;
    If Missing.Count() > 0 Then
        Raise "Dòng " + String(Line.LineKey) + ": thiếu dự án " + StrConcat(Missing, ", ") + " trong bảng đo " + TrimAll(Line.SourceReference) + ".";
    EndIf;
    For Each Selection In Selected Do
        If Expected.Get(Selection.Key) = Undefined Then
            Raise "Dòng " + String(Line.LineKey) + ": dự án " + Selection.Key.Code + " không thuộc bảng đo " + TrimAll(Line.SourceReference) + ".";
        EndIf;
    EndDo;
EndProcedure

Function MatchesHistoricalScope(Bill, Line, Selected)
    If Selected.Count() = 0 Or Bill.Ref.IsEmpty() Or Not ProjectWorkflows.IsHistorical(Bill.Ref) Then Return False; EndIf;
    Original = Bill.Ref.GetObject();
    If Original.ServiceMonth <> BegOfMonth(Bill.ServiceMonth) Then Return False; EndIf;
    OldLines = Original.BillLines.FindRows(New Structure("LineKey", Line.LineKey));
    If OldLines.Count() <> 1 Then Return False; EndIf;
    OldLine = OldLines[0];
    If OldLine.AllocationMethod <> Enums.AllocationMethods.ByUsage Or OldLine.Service <> Line.Service
        Or Upper(TrimAll(OldLine.SourceReference)) <> Upper(TrimAll(Line.SourceReference)) Then Return False; EndIf;

    HistoricalUsage = Original.UsageLines.FindRows(New Structure("LineKey", Line.LineKey));
    If HistoricalUsage.Count() <> Selected.Count() Then Return False; EndIf;
    For Each OldUsage In HistoricalUsage Do
        Usage = Selected.Get(OldUsage.Project);
        If Usage = Undefined Then Return False; EndIf;
        If ValueIsFilled(OldUsage.SourceUsage) Or ValueIsFilled(Usage.SourceUsage)
            Or OldUsage.UsageQuantity <> Usage.UsageQuantity Then Return False; EndIf;
    EndDo;
    Return True;
EndFunction
