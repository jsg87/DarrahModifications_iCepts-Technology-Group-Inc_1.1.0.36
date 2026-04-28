codeunit 50046 ITGWhseActPostYesNoHandler
{
    /*
        iCepts WRW 12/12/24 - A01417 #13 - Go Live
    */
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Act.-Post (Yes/No)", 'OnBeforeConfirmPost', '', true, true)]
    local procedure OnBeforeConfirmPost(var WhseActivLine: Record "Warehouse Activity Line"; var HideDialog: Boolean; var Selection: Integer; var DefaultOption: Integer; var IsHandled: Boolean; var PrintDoc: Boolean)
    begin
        DefaultOption:=1;
    end;
}
