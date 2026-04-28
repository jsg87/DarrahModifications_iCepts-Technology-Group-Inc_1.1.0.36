codeunit 50032 ICPSalesQuoteToOrderYNHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order (Yes/No)", 'OnBeforeRun', '', true, true)]
    local procedure "Sales-Quote to Order (Yes/No)_OnBeforeRun"(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        Customer: Record Customer;
        CustCheckCreditLimit: Codeunit ICPCustCheckCrLimit;
        DSText000: Label 'ENU=Do you want to go to the order now?';
        DEText001: Label 'ENU=Customer %1 has been blocked.  Check the Customer comments for reason.';
    begin
        //DE2
        IF(SalesHeader."Document Type" = SalesHeader."Document Type"::Quote) AND (SalesHeader."Bill-to Customer No." <> '')THEN //DE begin
 IF Customer.GET(SalesHeader."Bill-to Customer No.")THEN IF(Customer.Blocked = Customer.Blocked::Invoice) or (Customer.Blocked = customer.Blocked::Ship)then //DE end
 IF CustCheckCreditLimit.SalesHeaderCheck(SalesHeader)THEN ERROR(DEText001, SalesHeader."Bill-to Customer No.");
    //end DE2
    end;
}
