codeunit 50023 ICPResourceJournalLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Res. Journal Line", 'OnAfterCopyResJnlLineFromSalesLine', '', true, true)]
    local procedure "Requisition Line_ OnAfterCopyResJnlLineFromSalesLine"(var Salesline: Record "Sales Line"; var ResJnlLine: Record "Res. Journal Line")
    var
        GenPostingSetup: Record "General Posting Setup";
    begin
        //DE41 START
        IF GenPostingSetup.GET(ResJnlLine."Gen. Bus. Posting Group", ResJnlLine."Gen. Prod. Posting Group")THEN BEGIN
            IF ResJnlLine."Total Price" < 0 THEN ResJnlLine."Posted Sales Account":=GenPostingSetup."Sales Account"
            ELSE
                ResJnlLine."Posted Sales Account":=GenPostingSetup."Sales Credit Memo Account";
            //               IF ("Posted Sales Account" >= '40010') AND ("Posted Sales Account" <= '45001') THEN DE41.1
            IF(ResJnlLine."Posted Sales Account" > '39999') AND (ResJnlLine."Posted Sales Account" < '50000')THEN //DE41.1
 ResJnlLine."Include in Sales":=TRUE;
        END;
        ResJnlLine."Document Line No.":=SalesLine."Line No.";
        ResJnlLine."Salesperson 1 Code":=SalesLine."Salesperson 1 Code";
        ResJnlLine."Salesperson 2 Code":=SalesLine."Salesperson 2 Code";
        ResJnlLine."Salesperson 1 Comm.":=SalesLine."Salesperson 1 Comm.";
        ResJnlLine."Salesperson 2 Comm.":=SalesLine."Salesperson 2 Comm.";
        ResJnlLine."Discount Amount":=SalesLine."Inv. Discount Amount" + SalesLine."Line Discount Amount";
        IF SalesLine."Document Type" IN[SalesLine."Document Type"::"Return Order", SalesLine."Document Type"::"Credit Memo"]THEN ResJnlLine."Document Type":=ResJnlLine."Document Type"::"Sales Credit Memo"
        ELSE
            ResJnlLine."Document Type":=ResJnlLine."Document Type"::"Sales Invoice";
    //DE41 FINISH
    end;
}
