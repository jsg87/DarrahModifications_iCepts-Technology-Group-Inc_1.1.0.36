codeunit 50031 ICPResJnlPostLineHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Res. Jnl.-Post Line", 'OnBeforeResLedgEntryInsert', '', true, true)]
    local procedure "Res. Jnl.-Post Line_OnBeforeResLedgEntryInsert"(var ResLedgerEntry: Record "Res. Ledger Entry"; ResJournalLine: Record "Res. Journal Line")
    begin
        //DE41 START
        ResLedgerEntry."Posted Sales Account":=ResJournalLine."Posted Sales Account";
        ResLedgerEntry."Include in Sales":=ResJournalLine."Include in Sales";
        ResLedgerEntry."Document Line No.":=ResJournalLine."Document Line No.";
        ResLedgerEntry."Salesperson 1 Code":=ResJournalLine."Salesperson 1 Code";
        ResLedgerEntry."Salesperson 2 Code":=ResJournalLine."Salesperson 2 Code";
        ResLedgerEntry."Salesperson 1 Comm.":=ResJournalLine."Salesperson 1 Comm.";
        ResLedgerEntry."Salesperson 2 Comm.":=ResJournalLine."Salesperson 2 Comm.";
        ResLedgerEntry."Discount Amount":=ResJournalLine."Discount Amount";
        ResLedgerEntry."Document Type":=ResJournalLine."Document Type";
    end;
}
