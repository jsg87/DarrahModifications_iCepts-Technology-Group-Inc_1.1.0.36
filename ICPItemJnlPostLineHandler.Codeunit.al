codeunit 50039 ICPItemJnlPostLineHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertValueEntry', '', true, true)]
    local procedure "Item Jnl.-Post Line_OnBeforeInsertValueEntry"(var ValueEntry: Record "Value Entry"; ItemJournalLine: Record "Item Journal Line"; var ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L"; CalledFromAdjustment: Boolean; var OldItemLedgEntry: Record "Item Ledger Entry"; var Item: Record "Item"; TransferItem: Boolean; var GlobalValueEntry: Record "Value Entry")
    begin
        //DE12.1 START
        ValueEntry."Salesperson 1 Code":=ItemJournalLine."Salesperson 1 Code";
        ValueEntry."Salesperson 2 Code":=ItemJournalLine."Salesperson 2 Code";
        ValueEntry."Salesperson 1 Comm.":=ItemJournalLine."Salesperson 1 Comm.";
        ValueEntry."Salesperson 2 Comm.":=ItemJournalLine."Salesperson 2 Comm.";
        //DE12 FINISH
        ValueEntry."Order Date":=ItemJournalLine."Order Date"; //DE37
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertItemLedgEntry', '', true, true)]
    local procedure "Item Jnl.-Post Line_OnBeforeInsertItemLedgEntry"(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; TransferItem: Boolean; OldItemLedgEntry: Record "Item Ledger Entry"; ItemJournalLineOrigin: Record "Item Journal Line")
    begin
        ItemLedgerEntry."Adj.Comment":=ItemJournalLine."Adj. Comment";
        //DE23 FINISH
        ItemLedgerEntry."Order Date":=ItemJournalLine."Order Date"; //DE37
    end;
}
