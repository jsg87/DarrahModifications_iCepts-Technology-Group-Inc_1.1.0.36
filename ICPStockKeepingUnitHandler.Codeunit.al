codeunit 50009 ICPStockKeepingUnitHandler
{
    [EventSubscriber(ObjectType::Report, Report::"Create Stockkeeping Unit", 'OnBeforeStockkeepingUnitInsert', '', true, true)]
    local procedure "Create Stockkeeping Unit_OnBeforeStockkeepingUnitInsert"(var StockkeepingUnit: Record "Stockkeeping Unit"; Item: Record "Item")
    begin
        //DE begin
        StockkeepingUnit."Rev. No.":=Item."Rev. No.";
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Stockkeeping Unit", 'OnAfterCopyFromItem', '', true, true)]
    local procedure "Stockkeeping Unit_OnAfterCopyFromItem"(var StockkeepingUnit: Record "Stockkeeping Unit"; Item: Record "Item")
    begin
        //DE begin
        StockkeepingUnit."Rev. No.":=Item."Rev. No.";
    //DE end
    end;
}
