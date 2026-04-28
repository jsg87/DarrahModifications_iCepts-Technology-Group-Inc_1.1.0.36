codeunit 50010 ICPJobEventHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Job", 'OnBeforeInsertEvent', '', false, False)]
    local procedure onBeforeJobInsert(var Rec: Record "Job")
    Begin
        //DE Start
        Rec."WIP Method":='Production Percent';
    end;
}
