codeunit 50047 ITGBomBufferHandler
{
    /*
    iCepts WRW 01/06/25 - RFM10543 - BOM Structure fields & export 
    */
    [EventSubscriber(ObjectType::Table, Database::"BOM Buffer", 'OnTransferFromBOMCompCopyFields', '', true, true)]
    local procedure OnTransferFromBOMCompCopyFields(var BOMBuffer: Record "BOM Buffer"; BOMComponent: Record "BOM Component")
    begin
        BOMBuffer."MFG Notes":=BOMComponent."MFG Notes";
        BOMBuffer."Component Ref":=BOMComponent.Position;
    end;
}
