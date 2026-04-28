Codeunit 50415 ICPReleasePurchaseDocument
{
    PROCEDURE ClosePurchReturn(VAR PurchHeader: Record "Purchase Header");
    VAR
        PurchLine: Record "Purchase Line";
        DE31Text001: Label 'ENU=Close not Allowed - Return Qty. Shipped Not Invd. must be equal to 0 in Purchase Line No. %1';
    BEGIN
        //START DE24.1
        IF PurchHeader."Document Type" <> PurchHeader."Document Type"::"Return Order" THEN EXIT;
        IF PurchHeader."Purchase Return Closed" THEN EXIT;
        PurchLine.SETRANGE("Document Type", PurchHeader."Document Type");
        PurchLine.SETRANGE("Document No.", PurchHeader."No.");
        PurchLine.SETFILTER("Return Qty. Shipped Not Invd.", '<>%1', 0);
        IF PurchLine.FINDFIRST THEN ERROR(DE31Text001, PurchLine."Line No.");
        PurchHeader."Purchase Return Closed":=TRUE;
        PurchHeader."Purch. Ret. Closed-Not Posted":=TRUE;
        PurchHeader.MODIFY(TRUE);
    END;
//FINISH DE24.1
}
