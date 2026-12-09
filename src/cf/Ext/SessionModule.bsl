Procedure SessionParametersSetting(Parameters)
    If Parameters = Undefined Or Parameters.Find("WorkflowUserId") <> Undefined Then
        SessionParameters.WorkflowUserId = String(InfoBaseUsers.CurrentUser().UUID);
    EndIf;
EndProcedure