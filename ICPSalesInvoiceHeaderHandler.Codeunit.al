codeunit 50026 ICPSalesInvoiceHeaderHandler
{
    [EventSubscriber(ObjectType::Table, DATABASE::"Sales Invoice Header", 'OnAfterValidateEvent', 'Salesperson Code', false, false)]
    local procedure SalesInvoiceHeader_OnAfterValidateSalespersonCode(var Rec: Record "Sales Invoice Header"; var xRec: Record "Sales Invoice Header"; CurrFieldNo: Integer)
    var
        Salesperson: Record "Salesperson/Purchaser";
        DEText002: label 'Salesperson %1 has been change in the header but not the lines. \You will need to manually change the lines.';
    begin
        //DE3
        IF(xRec."Salesperson Code" <> Rec."Salesperson Code") AND (Rec."Salesperson Code" <> '')THEN IF Salesperson.GET(Rec."Salesperson Code")THEN Rec."Salesperson 1 Comm.":=Salesperson."Commission %";
        IF Rec."Salesperson Code" = '' THEN Rec."Salesperson 1 Comm.":=0;
        MESSAGE(DEText002, '1');
    end;
}
