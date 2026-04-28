codeunit 50024 ICPResourceHandler
{
    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure MyProcedure(var Rec: Record Resource; RunTrigger: Boolean)
    begin
    end;
    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnBeforeInsertEvent', '', false, false)]
    local procedure Resource_onBeforeInsertEvent(var Rec: Record Resource; RunTrigger: Boolean)
    begin
        //DE begin
        Rec."User Id on Insert":=UserId();
    //DE end
    end;
}
