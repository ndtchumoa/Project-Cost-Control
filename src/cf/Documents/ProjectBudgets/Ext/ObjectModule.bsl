Procedure BeforeWrite(Cancel, WriteMode, PostingMode)
    If WriteMode <> DocumentWriteMode.UndoPosting And ValueIsFilled(BudgetMonth) Then
        BudgetMonth = BegOfMonth(BudgetMonth);
        If WriteMode <> DocumentWriteMode.Posting And ProjectWorkflows.IsHistorical(Ref) Then
            CheckBudgetSources();
        EndIf;
    EndIf;
EndProcedure

Procedure LockBudgets()
    DataGuard = New DataLock;
    GuardItem = DataGuard.Add("InformationRegister.ApprovedBudgets");
    GuardItem.Mode = DataLockMode.Exclusive;
    DataGuard.Lock();
EndProcedure

Procedure DeleteOwnBudgets()
    Q = New Query;
    Q.Text = "SELECT B.Period AS Period, B.Project AS Project
    |FROM InformationRegister.ApprovedBudgets AS B
    |WHERE B.SourceBudget = &Owner";
    Q.SetParameter("Owner", Ref);
    Found = Q.Execute().Select();
    While Found.Next() Do
        Record = InformationRegisters.ApprovedBudgets.CreateRecordManager();
        Record.Period = Found.Period;
        Record.Project = Found.Project;
        Record.Read();
        If Record.SourceBudget = Ref Then
            Record.Delete();
        EndIf;
    EndDo;
EndProcedure

Procedure Posting(Cancel, Mode)
    If Not ValueIsFilled(BudgetMonth) Or BudgetLines.Count() = 0 Then
        Raise "Cần tháng ngân sách và ít nhất một dòng dự án.";
    EndIf;
    Seen = New Map;
    For Each Line In BudgetLines Do
        If Not ValueIsFilled(Line.Project) Or Line.Amount < 0
            Or Seen.Get(Line.Project) <> Undefined Then
            Raise "Kiểm tra dự án trống, trùng hoặc hạn mức âm.";
        EndIf;
        Seen.Insert(Line.Project, True);
    EndDo;
    CheckBudgetSources();
    MonthStart = BegOfMonth(BudgetMonth);
    LockBudgets();
    Q = New Query;
    Q.Text = "SELECT TOP 1 B.SourceBudget AS Owner
    |FROM InformationRegister.ApprovedBudgets AS B
    |WHERE B.Period = &MonthStart AND B.SourceBudget <> &Owner";
    Q.SetParameter("MonthStart", MonthStart);
    Q.SetParameter("Owner", Ref);
    If Not Q.Execute().IsEmpty() Then
        Raise "Tháng này đã có chứng từ ngân sách khác ghi sổ.";
    EndIf;
    DeleteOwnBudgets();
    For Each Line In BudgetLines Do
        Record = InformationRegisters.ApprovedBudgets.CreateRecordManager();
        Record.Period = MonthStart;
        Record.Project = Line.Project;
        Record.Amount = Line.Amount;
        Record.SourceBudget = Ref;
        Record.Write();
    EndDo;
EndProcedure

Procedure UndoPosting(Cancel)
    LockBudgets();
    DeleteOwnBudgets();
EndProcedure
Procedure CheckBudgetSources()
    Original = Undefined;
    If Not ThisObject.IsNew() Then Original = Ref.GetObject(); EndIf;
    For Each Entry In BudgetLines Do
        If ValueIsFilled(Entry.SourceProposal) Then
            Source = Entry.SourceProposal.GetObject();
            If Source.Status <> Enums.BudgetProposalStatuses.Approved
                Or Source.Project <> Entry.Project Or Source.BudgetMonth <> BudgetMonth
                Or Source.Amount <> Entry.Amount Then
                Raise "Đề xuất phải được duyệt và khớp dự án, tháng, số tiền.";
            EndIf;
        Else
            SameHistoricalLine = False;
            If Original <> Undefined And ProjectWorkflows.IsHistorical(Ref) And Original.BudgetMonth = BudgetMonth Then
                For Each Line In Original.BudgetLines Do
                    If Line.Project = Entry.Project And Line.Amount = Entry.Amount And Not ValueIsFilled(Line.SourceProposal) Then
                        SameHistoricalLine = True;
                    EndIf;
                EndDo;
            EndIf;
            If Not SameHistoricalLine Then Raise "Chọn đề xuất đã duyệt cho mỗi dòng ngân sách."; EndIf;
        EndIf;
    EndDo;
EndProcedure
