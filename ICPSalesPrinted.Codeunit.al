Codeunit 50313 ICPSalesPrinted
{
    PROCEDURE UpdatePickPrinted(VAR SalesHeader: Record "Sales Header");
    BEGIN
        SalesHeader.SETRANGE("Document Type", SalesHeader."Document Type");
        SalesHeader.SETRANGE("No.", SalesHeader."No.");
        IF SalesHeader.FINDFIRST THEN BEGIN
            SalesHeader."No. Pick Printed"+=1;
            SalesHeader.MODIFY;
            COMMIT;
        END;
    END;
}
