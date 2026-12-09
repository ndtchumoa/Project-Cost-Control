&AtClient
Procedure SendForReview(Command)
    ChangeStatus("Submitted");
EndProcedure

&AtClient
Procedure ConfirmOrApprove(Command)
    ChangeStatus("Approved");
EndProcedure

&AtClient
Procedure ReturnForRevision(Command)
    ChangeStatus("Returned");
EndProcedure

&AtClient
Procedure ChangeStatus(StatusName)
    PreviousStatus = Object.Status;
    Object.Status = PredefinedValue("Enum.BudgetProposalStatuses." + StatusName);
    Try
        SaveWorkflowAtServer();
    Except
        Object.Status = PreviousStatus;
        Message(ErrorDescription());
    EndTry;
EndProcedure

&AtServer
Procedure SaveWorkflowAtServer()
    DocumentObject = FormAttributeToValue("Object");
    ProjectWorkflows.Save(DocumentObject);
    ValueToFormAttribute(DocumentObject, "Object");
    Modified = False;
    ApplyWorkflowFormState();
EndProcedure

&AtClient
Procedure SaveDraft(Command)
    Try
        SaveWorkflowAtServer();
    Except
        Message(ErrorDescription());
    EndTry;
EndProcedure

&AtServer
Procedure OnCreateAtServer(Cancel, StandardProcessing)
    ApplyWorkflowFormState();
EndProcedure

&AtServer
Procedure ApplyWorkflowFormState()
    CanAuthor = False;
    CanReview = False;
    For Each BusinessRole In InfoBaseUsers.CurrentUser().Roles Do
        CanAuthor = CanAuthor Or BusinessRole.Name = "ProjectManager";
        CanReview = CanReview Or BusinessRole.Name = "Director";
    EndDo;
    CanAuthor = CanAuthor And (Not ValueIsFilled(Object.Status) Or Object.Status = Enums.BudgetProposalStatuses.Draft
        Or Object.Status = Enums.BudgetProposalStatuses.Returned)
        And (Not ValueIsFilled(Object.Ref) Or Object.CreatedBy = String(InfoBaseUsers.CurrentUser().UUID));
    CanReview = CanReview And Object.Status = Enums.BudgetProposalStatuses.Submitted
        And Object.CreatedBy <> String(InfoBaseUsers.CurrentUser().UUID);
    For Each FieldName In StrSplit("Date,Project,BudgetMonth,Amount,Justification", ",") Do
        Items[FieldName].ReadOnly = Not CanAuthor Or (FieldName = "Date" And ValueIsFilled(Object.Ref));
    EndDo;
    Items.ReviewComment.ReadOnly = Not CanReview;
    Items.SaveDraftButton.Visible = CanAuthor;
    Items.SendForReviewButton.Visible = CanAuthor;
    Items.ConfirmOrApproveButton.Visible = CanReview;
    Items.ReturnForRevisionButton.Visible = CanReview;
EndProcedure
