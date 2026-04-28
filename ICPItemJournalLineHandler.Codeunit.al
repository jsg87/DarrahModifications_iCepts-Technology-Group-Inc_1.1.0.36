codeunit 50015 ICPItemJournalLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnValidateItemNoOnAfterGetItem', '', true, true)]
    local procedure "Item Journal Line_OnValidateItemNoOnAfterGetItem"(var ItemJournalLine: Record "Item Journal Line"; Item: Record "Item")
    begin
        //DE begin
        IF Item."Item Tracking Code" <> '' THEN ItemJournalLine."Serial No. Item":=TRUE;
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromSalesLine', '', true, true)]
    local procedure "Item Journal Line_OnAfterCopyItemJnlLineFromSalesLine"(var ItemJnlLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    begin
        //DE12.1 START
        ItemJnlLine."Salesperson 1 Code":=SalesLine."Salesperson 1 Code";
        ItemJnlLine."Salesperson 2 Code":=SalesLine."Salesperson 2 Code";
        ItemJnlLine."Salesperson 1 Comm.":=SalesLine."Salesperson 1 Comm.";
        ItemJnlLine."Salesperson 2 Comm.":=SalesLine."Salesperson 2 Comm.";
        //DE12 FINISH
        //JM6 Start
        ItemJnlLine."Job No.":=SalesLine."Job No.";
        ItemJnlLine."Job Task No.":=SalesLine."Job Task No.";
    //end JM6
    end;
}
