Procedure ValidateAndLog(Doc) Export
    Actor = String(InfoBaseUsers.CurrentUser().UUID);
    IsUsage = TypeOf(Doc) = Type("DocumentObject.UsageSubmissions");
    If IsUsage Then
        States = Enums.UsageSubmissionStatuses;
        FinalStatus = States.Confirmed;
        AuthorRole = "TechnicalEmployee";
        ReviewerRole = "ProjectManager";
        TableName = "Document.UsageSubmissions";
    Else
        States = Enums.BudgetProposalStatuses;
        FinalStatus = States.Approved;
        AuthorRole = "ProjectManager";
        ReviewerRole = "Director";
        TableName = "Document.BudgetProposals";
    EndIf;
    Lock = New DataLock;
    LockPart = Lock.Add(TableName);
    LockPart.Mode = DataLockMode.Exclusive;
    Lock.Lock();

    Old = Undefined;
    If Not Doc.IsNew() Then
        Old = Doc.Ref.GetObject();
    EndIf;
    Doc.Transitions.Clear();
    If Old = Undefined Then
        Doc.SetNewNumber();
        Doc.CreatedBy = Actor;
        Doc.SubmittedBy = "";
        Doc.SubmittedAt = Date(1,1,1);
        Doc.ReviewedBy = "";
        Doc.ReviewedAt = Date(1,1,1);
        Previous = States.Draft;
    Else
        Doc.CreatedBy = Old.CreatedBy;
        Doc.SubmittedBy = Old.SubmittedBy;
        Doc.SubmittedAt = Old.SubmittedAt;
        Doc.ReviewedBy = Old.ReviewedBy;
        Doc.ReviewedAt = Old.ReviewedAt;
        Previous = Old.Status;
        For Each Entry In Old.Transitions Do
            FillPropertyValues(Doc.Transitions.Add(), Entry);
        EndDo;
        If Doc.Date <> Old.Date Or Doc.Number <> Old.Number Then
            Raise "Ngày và số của chứng từ đã lưu được giữ cố định.";
        EndIf;
    EndIf;
    If Doc.DeletionMark Then Raise "Hồ sơ có nhật ký không được đánh dấu xóa."; EndIf;
    If Not ValueIsFilled(Doc.Status) Then Doc.Status = States.Draft; EndIf;
    If IsUsage And ValueIsFilled(Doc.ServiceMonth) Then
        Doc.ServiceMonth = BegOfMonth(Doc.ServiceMonth);
    ElsIf Not IsUsage And ValueIsFilled(Doc.BudgetMonth) Then
        Doc.BudgetMonth = BegOfMonth(Doc.BudgetMonth);
    EndIf;

    If Previous = States.Draft Or Previous = States.Returned Then
        If Not HasRole(AuthorRole) Or Doc.CreatedBy <> Actor Then
            Raise "Chỉ người lập được sửa và gửi hồ sơ.";
        EndIf;
        RequireAssignment(Doc.Project, Actor, AuthorRole);
        If Doc.Status <> Previous And Doc.Status <> States.Submitted Then
            Raise "Chỉ được gửi hồ sơ từ nháp hoặc trả lại.";
        EndIf;
        Doc.ReviewComment = ?(Old = Undefined, "", Old.ReviewComment);
        If Doc.Status = States.Submitted Then
            If IsUsage Then
                If Not ValueIsFilled(Doc.Service) Or Not ValueIsFilled(Doc.ServiceMonth)
                    Or Doc.UsageQuantity <= 0 Or Not ValueIsFilled(TrimAll(Doc.SourceReference))
                    Or Not ValueIsFilled(Doc.Service.UsageUnit) Then
                    Raise "Cần dịch vụ, tháng, số đo dương, đơn vị đo và nguồn.";
                EndIf;
                Doc.UsageUnit = Doc.Service.UsageUnit;
            Else
                If Not ValueIsFilled(Doc.BudgetMonth) Or Doc.Amount < 0
                    Or Not ValueIsFilled(TrimAll(Doc.Justification)) Then
                    Raise "Cần tháng, hạn mức không âm và căn cứ đề xuất.";
                EndIf;
            EndIf;
            Doc.SubmittedBy = Actor;
            Doc.SubmittedAt = CurrentDate();
            Doc.ReviewedAt = Date(1,1,1);
            Doc.ReviewedBy = "";
            Doc.ReviewComment = "";
        ElsIf IsUsage Then
            Doc.UsageUnit = "";
        EndIf;
    ElsIf Previous = States.Submitted Then
        If Not HasRole(ReviewerRole) Or Actor = Old.CreatedBy Then
            Raise "Người duyệt phải đúng vai trò và khác người lập.";
        EndIf;
        If IsUsage Then RequireAssignment(Old.Project, Actor, ReviewerRole); EndIf;
        If Doc.Project <> Old.Project Then Raise "Không thể đổi dự án khi duyệt."; EndIf;
        Fields = ?(IsUsage,"Service,ServiceMonth,UsageQuantity,UsageUnit,SourceReference","BudgetMonth,Amount,Justification");
        For Each FieldName In StrSplit(Fields,",") Do
            If Doc[FieldName] <> Old[FieldName] Then Raise "Người duyệt không sửa nội dung đã gửi."; EndIf;
        EndDo;
        If Doc.Status = States.Returned Then
            If Not ValueIsFilled(TrimAll(Doc.ReviewComment)) Then Raise "Nhập lý do trả lại."; EndIf;
        ElsIf Doc.Status = FinalStatus Then
            RequireUniqueFinal(Doc, IsUsage, TableName, FinalStatus);
        Else
            Raise "Chỉ được duyệt hoặc trả lại hồ sơ đã gửi.";
        EndIf;
        Doc.ReviewedBy = Actor;
        Doc.ReviewedAt = CurrentDate();
    Else
        Raise "Hồ sơ đã duyệt chỉ được đọc.";
    EndIf;
    If Doc.Status <> Previous Then
        Entry = Doc.Transitions.Add();
        Entry.FromStatus = Previous;
        Entry.ToStatus = Doc.Status;
        Entry.ActorId = Actor;
        Entry.ChangedAt = CurrentDate();
        Entry.Reason = Doc.ReviewComment;
    EndIf;
EndProcedure

Procedure RequireAssignment(Project, Actor, RoleName)
    If Not ValueIsFilled(Project) Then Raise "Chọn dự án đã được phân công."; EndIf;
    Query = New Query("SELECT TOP 1 A.Project AS Project FROM InformationRegister.ProjectAssignments AS A
        |WHERE A.Project = &Project AND A.UserId = &UserId AND A.AssignmentRole = &AssignmentRole");
    Query.SetParameter("Project", Project);
    Query.SetParameter("UserId", Actor);
    Query.SetParameter("AssignmentRole", Enums.ProjectAssignmentRoles[RoleName]);
    If Query.Execute().IsEmpty() Then Raise "Tài khoản chưa được phân công vào dự án."; EndIf;
EndProcedure

Procedure RequireUniqueFinal(Doc, IsUsage, TableName, FinalStatus)
    PeriodField = ?(IsUsage, "ServiceMonth", "BudgetMonth");
    Query = New Query("SELECT TOP 1 D.Ref AS Ref FROM " + TableName + " AS D
        |WHERE D.Project = &Project AND D.Status = &FinalStatus AND D.Ref <> &Ref AND D."
        + PeriodField + " = &Month" + ?(IsUsage, " AND D.Service = &Service", ""));
    Query.SetParameter("Project", Doc.Project);
    Query.SetParameter("FinalStatus", FinalStatus);
    Query.SetParameter("Ref", Doc.Ref);
    Query.SetParameter("Month", Doc[PeriodField]);
    If IsUsage Then Query.SetParameter("Service", Doc.Service); EndIf;
    If Not Query.Execute().IsEmpty() Then Raise "Đã có hồ sơ được duyệt cho cùng dự án và kỳ."; EndIf;
EndProcedure

Function HasRole(RoleName)
    For Each Role In InfoBaseUsers.CurrentUser().Roles Do
        If Role.Name = RoleName Then Return True; EndIf;
    EndDo;
    Return False;
EndFunction

Function IsHistorical(Reference) Export
    If Reference.IsEmpty() Then Return False; EndIf;
    Query = New Query("SELECT TOP 1 H.DocumentId AS DocumentId FROM InformationRegister.HistoricalSourceDocuments AS H WHERE H.DocumentId = &DocumentId");
    Query.SetParameter("DocumentId", String(Reference.UUID()));
    Return Not Query.Execute().IsEmpty();
EndFunction

Procedure Save(Doc) Export
    // BeforeWrite xác minh lại người dùng thực tế, phạm vi và trạng thái.
    If TypeOf(Doc) <> Type("DocumentObject.UsageSubmissions") And TypeOf(Doc) <> Type("DocumentObject.BudgetProposals") Then
        Raise "Chứng từ không thuộc quy trình.";
    EndIf;
    Doc.Write();
EndProcedure
