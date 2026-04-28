codeunit 50035 ICPSalessPostYesNoHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", 'OnBeforeConfirmPost', '', true, true)]
    local procedure "Sales-Post (Yes/No)_OnBeforeConfirmPost"(var SalesHeader: Record "Sales Header"; var DefaultOption: Integer; var Result: Boolean; var IsHandled: Boolean)
    begin
        SalesHeader.TESTFIELD(Status, SalesHeader.Status::Released); //DE6.9 Added
    end;
}
