&AtClient
Procedure ProposalChanged(Item)
    Row = Items.BudgetLines.CurrentData;
    If Row = Undefined Or Not ValueIsFilled(Row.SourceProposal) Then Return; EndIf;
    Try
        Values = ReadProposal(Row.SourceProposal);
    Except
        Row.SourceProposal = Undefined;
        Message(ErrorDescription());
        Return;
    EndTry;
    Row.Project = Values.Project;
    Row.Amount = Values.Amount;
    If Not ValueIsFilled(Object.BudgetMonth) Then Object.BudgetMonth = Values.BudgetMonth; EndIf;
EndProcedure

&AtServerNoContext
Function ReadProposal(Source)
    If Source.Status <> Enums.BudgetProposalStatuses.Approved Then Raise "Chọn đề xuất đã duyệt."; EndIf;
    Return New Structure("Project,Amount,BudgetMonth",Source.Project,Source.Amount,Source.BudgetMonth);
EndFunction