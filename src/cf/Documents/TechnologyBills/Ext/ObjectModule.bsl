Procedure BeforeWrite(Cancel, WriteMode, PostingMode)
    If WriteMode = DocumentWriteMode.UndoPosting Then
        Return;
    EndIf;
    InvoiceNumber = Upper(TrimAll(InvoiceNumber));
    If Not ValueIsFilled(Vendor) Or Not ValueIsFilled(InvoiceNumber)
        Or Not ValueIsFilled(ServiceMonth) Then
        Raise "Cần nhà cung cấp, số hóa đơn và tháng dịch vụ.";
    EndIf;
    ServiceMonth = BegOfMonth(ServiceMonth);
    If WriteMode <> DocumentWriteMode.Posting And ProjectWorkflows.IsHistorical(Ref) Then
        CheckUsageSources();
    EndIf;

    // Các phiên nhập hóa đơn của cùng một nhà cung cấp dùng chung khóa.
    VendorLock = New DataLock;
    LockItem = VendorLock.Add("Catalog.Vendors");
    LockItem.Mode = DataLockMode.Exclusive;
    LockItem.SetValue("Ref", Vendor);
    VendorLock.Lock();
    Q = New Query;
    Q.Text = "SELECT TOP 1 H.Ref AS BillRef
    |FROM Document.TechnologyBills AS H
    |WHERE H.Vendor = &Vendor AND H.InvoiceNumber = &InvoiceNumber
    |AND H.Ref <> &CurrentRef";
    Q.SetParameter("Vendor", Vendor);
    Q.SetParameter("InvoiceNumber", InvoiceNumber);
    Q.SetParameter("CurrentRef", Ref);
    If Not Q.Execute().IsEmpty() Then
        Raise "Số hóa đơn đã tồn tại cho nhà cung cấp này.";
    EndIf;
EndProcedure

Procedure Posting(Cancel, Mode)
    If Not ValueIsFilled(Vendor) Or Not ValueIsFilled(TrimAll(InvoiceNumber))
        Or Not ValueIsFilled(ServiceMonth) Then
        Raise "Thiếu nhà cung cấp, số hóa đơn hoặc tháng dịch vụ.";
    EndIf;
    CheckUsageSources();
    Rows = CostAllocations.Calculate(ThisObject);
    Movements = RegisterRecords.ProjectCosts;
    Movements.Write = True;
    Movements.Clear();
    For Each Entry In Rows Do
        Movement = Movements.Add();
        Movement.Period = BegOfMonth(ServiceMonth);
        FillPropertyValues(Movement, Entry, "LineKey,Service,Project,Amount");
    EndDo;
EndProcedure

Procedure UndoPosting(Cancel)
    // AutoDeleteOnUnpost xóa phát sinh của chính Ref khi hủy thành công.
    // Không cần ghi một bộ phát sinh âm để đảo số tiền.
EndProcedure
Function LegacyUsage(Doc, Row, BillLine)
    If Doc.IsNew() Or Not ProjectWorkflows.IsHistorical(Doc.Ref) Then Return False; EndIf;
    Original = Doc.Ref.GetObject();
    If Original.ServiceMonth <> Doc.ServiceMonth Then Return False; EndIf;
    For Each Line In Original.BillLines Do
        If Line.LineKey = Row.LineKey And Line.Service = BillLine.Service Then
            For Each Entry In Original.UsageLines Do
                If Entry.LineKey = Row.LineKey And Entry.Project = Row.Project
                    And Entry.UsageQuantity = Row.UsageQuantity And Not ValueIsFilled(Entry.SourceUsage) Then
                    Return True;
                EndIf;
            EndDo;
        EndIf;
    EndDo;
    Return False;
EndFunction

Procedure CheckUsageSources()
    For Each Row In UsageLines Do
        BillLine = Undefined;
        For Each Line In BillLines Do
            If Line.LineKey = Row.LineKey Then BillLine = Line; Break; EndIf;
        EndDo;
        If BillLine = Undefined Then Raise "Số đo không có dòng dịch vụ."; EndIf;
        If Not ValueIsFilled(Row.SourceUsage) Then
            If Not LegacyUsage(ThisObject, Row, BillLine) Then
                Raise "Chọn phiếu số đo đã xác nhận cho dòng dùng chung.";
            EndIf;
            Continue;
        EndIf;
        Source = Row.SourceUsage.GetObject();
        If Source.Status <> Enums.UsageSubmissionStatuses.Confirmed
            Or Source.Project <> Row.Project Or Source.Service <> BillLine.Service
            Or Source.ServiceMonth <> ServiceMonth Or Source.UsageQuantity <> Row.UsageQuantity Then
            Raise "Phiếu số đo không khớp dự án, dịch vụ, tháng hoặc số lượng.";
        EndIf;
    EndDo;
EndProcedure
