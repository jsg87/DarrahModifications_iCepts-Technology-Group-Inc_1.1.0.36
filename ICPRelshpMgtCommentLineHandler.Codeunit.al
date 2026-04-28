codeunit 50025 ICPRelshpMgtCommentLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Rlshp. Mgt. Comment Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure RlshpMgtCommentLine_OnBeforeDeleteEvent(var Rec: Record "Rlshp. Mgt. Comment Line"; RunTrigger: Boolean)
    var
        UserSetup: Record "User Setup";
    begin
        //DE43.2 - Begin
        IF Rec."Table Name" = "Rlshp. Mgt. Comment Line Table Name"::Contact THEN UserSetup.CheckCommentDeletePermission();
    //DE43.2 - End
    end;
    [EventSubscriber(ObjectType::Table, Database::"Rlshp. Mgt. Comment Line", 'OnAfterSetUpNewLine', '', false, false)]
    local procedure OnAfterSetUpNewLine(var RlshpMgtCommentLineRec: Record "Rlshp. Mgt. Comment Line"; var RlshpMgtCommentLineFilter: Record "Rlshp. Mgt. Comment Line")
    begin
        RlshpMgtCommentLineRec."User ID":=USERID(); //DE
    end;
}
