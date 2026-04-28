codeunit 50034 ICPSalesPostPrintHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post + Print", 'OnBeforeConfirmPost', '', true, true)]
    local procedure "Sales-Post + Print_OnBeforeConfirmPost"(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var SendReportAsEmail: Boolean; var DefaultOption: Integer)
    begin
        SalesHeader.TESTFIELD(Status, SalesHeader.Status::Released); //DE6.9 Added
    end;
}
