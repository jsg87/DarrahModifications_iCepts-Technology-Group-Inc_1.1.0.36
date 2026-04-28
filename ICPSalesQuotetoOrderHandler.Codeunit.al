codeunit 50033 ICPSalesQuotetoOrderHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", 'OnBeforeOnRun', '', true, true)]
    local procedure "Sales-Quote to Order_OnBeforeOnRun"(var SalesHeader: Record "Sales Header")
    var
        Cust: Record Customer;
        Cust2: Record Customer;
        DEText006: Label 'ENU=Sell-to Customer %1 must go through the Approval Process before Quote can be converted.';
        DEText007: Label 'ENU=Bill-to Customer %1 must go through the Approval Process before Quote can be converted.';
    begin
        If Cust.get(SalesHeader."Sell-to Customer No.")then //DE49 START
 IF Cust."Quote Only" THEN ERROR(DEText006, Cust."No.");
        IF Cust2.GET(SalesHeader."Bill-to Customer No.")THEN IF Cust2."Quote Only" THEN ERROR(DEText007, Cust2."No.");
    //DE49 FINISH
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", 'OnBeforeDeleteSalesQuote', '', true, true)]
    local procedure "Sales-Quote to Order_OnBeforeDeleteSalesQuote"(var QuoteSalesHeader: Record "Sales Header"; var OrderSalesHeader: Record "Sales Header"; var IsHandled: Boolean; var SalesQuoteLine: Record "Sales Line")
    var
        Cust: Record Customer;
    begin
        //DE
        If Cust.get(OrderSalesHeader."Sell-to Customer No.")then IF(Cust."Country/Region Code" <> 'US') AND (Cust."Country/Region Code" <> 'USA')THEN IF Cust.Blocked = Cust.Blocked::" " THEN BEGIN
                    Cust.Blocked:=Cust.Blocked::Ship;
                    Cust.MODIFY;
                END;
    //end DE
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", 'OnBeforeInsertSalesOrderHeader', '', true, true)]
    local procedure "Sales-Quote to Order_OnBeforeInsertSalesOrderHeader"(var SalesOrderHeader: Record "Sales Header"; var SalesQuoteHeader: Record "Sales Header")
    begin
        //DE begin
        SalesOrderHeader."User Id on Insert":=SalesQuoteHeader."User Id on Insert"; // get from quote
        SalesOrderHeader."User Id on Make Order":=USERID;
    //DE end
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", 'OnBeforeInsertSalesOrderLine', '', true, true)]
    local procedure "Sales-Quote to Order_OnBeforeInsertSalesOrderLine"(var SalesOrderLine: Record "Sales Line"; SalesOrderHeader: Record "Sales Header"; SalesQuoteLine: Record "Sales Line"; SalesQuoteHeader: Record "Sales Header")
    begin
        //DE begin
        SalesOrderLine."Order Date":=SalesOrderHeader."Order Date";
    //DE end
    end;
}
