Codeunit 50414 "ICPReleaseSalesDocument"
{
    PROCEDURE CloseSalesReturn(VAR SalesHeader: Record "Sales Header");
    VAR
        SalesLine: Record "Sales Line";
        DE24Text001: Label 'Close not Allowed - Return Qty. Rcd. Not Invd. must be equal to 0 in Sales Line No. %1';
    BEGIN
        //START DE24.1
        IF SalesHeader."Document Type" <> SalesHeader."Document Type"::"Return Order" THEN EXIT;
        IF SalesHeader."Sales Return Closed" THEN EXIT;
        SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
        SalesLine.SETRANGE("Document No.", SalesHeader."No.");
        SalesLine.SETFILTER("Return Qty. Rcd. Not Invd.", '<>%1', 0);
        IF SalesLine.FINDFIRST THEN ERROR(DE24Text001, SalesLine."Line No.");
        SalesHeader."Sales Return Closed":=TRUE;
        SalesHeader."Sales Return Closed-not Posted":=TRUE;
        SalesHeader.MODIFY(TRUE);
    //FINISH DE24.1
    END;
}
