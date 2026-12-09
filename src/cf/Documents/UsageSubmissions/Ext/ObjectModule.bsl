Procedure BeforeWrite(Cancel, WriteMode, PostingMode)
    ProjectWorkflows.ValidateAndLog(ThisObject);
EndProcedure