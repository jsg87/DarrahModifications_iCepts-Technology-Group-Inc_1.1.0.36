codeunit 50040 ICPInventoryAdjustmentHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Adjustment", 'OnBeforePostItemJnlLine', '', true, true)]
    local procedure "Inventory Adjustment_OnBeforePostItemJnlLine"(var ItemJournalLine: Record "Item Journal Line"; OrigValueEntry: Record "Value Entry"; NewAdjustedCost: Decimal; NewAdjustedCostACY: Decimal; SkipUpdateJobItemCost: Boolean; var IsHandled: Boolean)
    begin
        //DE12.1 START
        ItemJournalLine."Salesperson 1 Code":=OrigValueEntry."Salesperson 1 Code";
        ItemJournalLine."Salesperson 2 Code":=OrigValueEntry."Salesperson 2 Code";
        ItemJournalLine."Salesperson 1 Comm.":=OrigValueEntry."Salesperson 1 Comm.";
        ItemJournalLine."Salesperson 2 Comm.":=OrigValueEntry."Salesperson 2 Comm.";
    //DE12 FINISH
    end;
}
