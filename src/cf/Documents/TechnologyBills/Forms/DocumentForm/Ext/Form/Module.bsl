&AtClient
Procedure PreviewAllocation(Command)
    ClearPreview();
    Try
        CalculatePreviewAtServer();
    Except
        Message(ErrorDescription());
    EndTry;
EndProcedure

&AtClient
Procedure ClearPreview()
    AllocationPreview.Clear();
    SourceTotal = 0;
    AllocatedTotal = 0;
    Difference = 0;
EndProcedure

&AtServer
Procedure CalculatePreviewAtServer()
    Bill = FormAttributeToValue("Object");
    Rows = CostAllocations.Calculate(Bill);
    AllocationPreview.Clear();
    SourceTotal = Bill.BillLines.Total("Amount");
    AllocatedTotal = 0;
    For Each Entry In Rows Do
        PreviewRow = AllocationPreview.Add();
        FillPropertyValues(PreviewRow, Entry);
        AllocatedTotal = AllocatedTotal + Entry.Amount;
    EndDo;
    Difference = SourceTotal - AllocatedTotal;
EndProcedure

&AtClient
Procedure BillStartEdit(Item, IsNewRow, IsCopy)
    If Not IsNewRow Then Return; EndIf;
    Current = Item.CurrentData;
    NextKey = 1;
    For Each BillRow In Object.BillLines Do
        NextKey = Max(NextKey, BillRow.LineKey + 1);
    EndDo;
    Current.LineKey = NextKey;
    If Not IsCopy Then Current.AllocationMethod = PredefinedValue("Enum.AllocationMethods.Direct"); EndIf;
    ClearPreview();
EndProcedure

&AtClient
Procedure UsageBeforeAdd(Item, Cancel, IsCopy, Parent, Folder)
    SelectedBill = Items.BillLines.CurrentData;
    If SelectedBill = Undefined Then
        Cancel = True;
    Else
        Cancel = SelectedBill.LineKey <= 0 Or SelectedBill.AllocationMethod <> PredefinedValue("Enum.AllocationMethods.ByUsage");
    EndIf;
    If Cancel Then Message("Chọn một dòng dịch vụ phân bổ theo mức sử dụng trước khi thêm số đo."); EndIf;
EndProcedure

&AtClient
Procedure UsageStartEdit(Item, IsNewRow, IsCopy)
    If Not IsNewRow Then Return; EndIf;
    Item.CurrentData.LineKey = Items.BillLines.CurrentData.LineKey;
    ClearPreview();
EndProcedure

&AtClient
Procedure BillBeforeDelete(Item, Cancel)
    For Each UsageRow In Object.UsageLines Do
        If UsageRow.LineKey = Item.CurrentData.LineKey Then
            Cancel = True;
            Message("Hãy xóa số đo của dòng dịch vụ này trước khi xóa dòng tiền.");
            Return;
        EndIf;
    EndDo;
EndProcedure

&AtClient
Procedure AllocationChanged(Item)
    ClearPreview();
EndProcedure

&AtClient
Procedure SourceUsageChanged(Item)
    ClearPreview();
    Row = Items.UsageLines.CurrentData;
    If Row = Undefined Or Not ValueIsFilled(Row.SourceUsage) Then Return; EndIf;
    Values = ReadUsage(Row.SourceUsage);
    Row.Project = Values.Project;
    Row.UsageQuantity = Values.UsageQuantity;
    For Each BillRow In Object.BillLines Do
        If BillRow.LineKey = Row.LineKey And Not ValueIsFilled(BillRow.SourceReference) Then
            BillRow.SourceReference = Values.SourceReference;
        EndIf;
    EndDo;
EndProcedure

&AtServerNoContext
Function ReadUsage(Source)
    Return New Structure("Project,UsageQuantity,SourceReference",Source.Project,Source.UsageQuantity,Source.SourceReference);
EndFunction
