codeunit 50041 ICPSalesPostHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesInvLineInsert', '', true, true)]
    local procedure "Sales-Post_OnBeforeSalesInvLineInsert"(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; var IsHandled: Boolean; PostingSalesLine: Record "Sales Line"; SalesShipmentHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header"; var ReturnReceiptHeader: Record "Return Receipt Header")
    begin
        //DE18
        SalesInvLine."Order Date":=SalesLine."Order Date";
        //DE35
        SalesInvLine."Promised Shipment Date":=SalesLine."Promised Delivery Date";
        SalesInvLine."Planned Shipment Date":=SalesLine."Planned Shipment Date";
    //DE35 END
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterUpdateLastPostingNos', '', true, true)]
    local procedure "Sales-Post_OnAfterUpdateLastPostingNos"(var SalesHeader: Record "Sales Header")
    begin
        //DE40 START
        If SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then Begin
            SalesHeader."Exception Ship Method Code":='';
            SalesHeader."Exception Ship Agent Code":='';
            SalesHeader."Exception Cust .Ship Acct No.":='';
            SalesHeader."Exception Ship Agent Serv Code":='';
            CLEAR(SalesHeader."Exception Shipping Time");
            SalesHeader."Reason Late":=SalesHeader."Reason Late"::" ";
        end;
    //DE40 FINISH
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnInsertShipmentHeaderOnAfterTransferfieldsToSalesShptHeader', '', true, true)]
    local procedure "Sales-Post_OnInsertShipmentHeaderOnAfterTransferfieldsToSalesShptHeader"(SalesHeader: Record "Sales Header"; var SalesShptHeader: Record "Sales Shipment Header")
    begin
        //DE40 START
        IF SalesHeader."Exception Ship Method Code" <> '' THEN SalesShptHeader."Shipment Method Code":=SalesHeader."Exception Ship Method Code";
        IF SalesHeader."Exception Ship Agent Code" <> '' THEN SalesShptHeader."Shipping Agent Code":=SalesHeader."Exception Ship Agent Code";
        IF SalesHeader."Exception Cust .Ship Acct No." <> '' THEN SalesShptHeader."Cust. Shipping Acct. No.":=SalesHeader."Exception Cust .Ship Acct No.";
        IF SalesHeader."Exception Ship Agent Serv Code" <> '' THEN SalesShptHeader."Shipping Agent Service Code":=SalesHeader."Exception Ship Agent Serv Code";
        IF FORMAT(SalesHeader."Exception Shipping Time") <> '' THEN SalesShptHeader."Shipping Time":=SalesHeader."Exception Shipping Time";
    //DE40 FINISH
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterInsertShipmentHeader', '', true, true)]
    local procedure "Sales-Post_OnAfterInsertShipmentHeader"(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header")
    var
        SalesSetup: Record "Sales & Receivables Setup";
        UPSViewingT: Record UPSViewingTable;
        ShipmentMethodT: Record "Shipment Method";
        ShippingAgentServT: Record "Shipping Agent Services";
    begin
        If Salessetup.Get()then begin
            //DE58 start
            IF SalesSetup."Activate UPS Integration" THEN BEGIN
                IF SalesShipmentHeader."Shipping Agent Code" = 'UPS' THEN BEGIN
                    UPSViewingT.INIT;
                    UPSViewingT.Shipment_No:=SalesShipmentHeader."No.";
                    UPSViewingT.Ship_To_Company_Name:=SalesShipmentHeader."Ship-to Name";
                    UPSViewingT.Ship_To_Contact_Name:=SalesShipmentHeader."Ship-to Contact";
                    UPSViewingT.Ship_To_Address:=SalesShipmentHeader."Ship-to Address";
                    UPSViewingT.Ship_To_Address_2:=SalesShipmentHeader."Ship-to Address 2";
                    UPSViewingT.Ship_To_City:=SalesShipmentHeader."Ship-to City";
                    UPSViewingT.Ship_To_State:=COPYSTR(SalesShipmentHeader."Ship-to County", 1, 2); //did this for foreign addresses
                    UPSViewingT.Ship_To_Zip:=SalesShipmentHeader."Ship-to Post Code";
                    UPSViewingT.Ship_To_Country:=SalesShipmentHeader."Ship-to Country/Region Code";
                    UPSViewingT.Shipping_Agent:='UPS';
                    IF ShipmentMethodT.GET(SalesShipmentHeader."Shipment Method Code")THEN UPSViewingT.Shipment_Bill_Method:=ShipmentMethodT."UPS Code";
                    IF ShippingAgentServT.GET(SalesShipmentHeader."Shipping Agent Code", SalesShipmentHeader."Shipping Agent Service Code")THEN UPSViewingT.Shipping_Service:=ShippingAgentServT."UPS Code";
                    UPSViewingT.Customer_PO_No:=SalesShipmentHeader."External Document No.";
                    UPSViewingT.Sales_Order_No:=SalesHeader."No.";
                    UPSViewingT.Customer_UPS_Account:=SalesShipmentHeader."Cust. Shipping Acct. No.";
                    UPSViewingT.INSERT;
                END;
            end;
        END;
    //DE58 stop  
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnInsertInvoiceHeaderOnAfterSalesInvHeaderTransferFields', '', true, true)]
    local procedure "Sales-Post_OnInsertInvoiceHeaderOnAfterSalesInvHeaderTransferFields"(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        //DE40 START
        IF SalesHeader."Exception Ship Method Code" <> '' THEN SalesInvoiceHeader."Shipment Method Code":=SalesHeader."Exception Ship Method Code";
        IF SalesHeader."Exception Ship Agent Code" <> '' THEN SalesInvoiceHeader."Shipping Agent Code":=SalesHeader."Exception Ship Agent Code";
        IF SalesHeader."Exception Cust .Ship Acct No." <> '' THEN SalesInvoiceHeader."Cust. Shipping Acct. No.":=SalesHeader."Exception Cust .Ship Acct No.";
    /* DRS 03/06/2023 Field missing sales invoice header
         IF SalesHeader."Exception Ship Agent Serv Code" <> '' THEN
             SalesInvoiceHeader."Shipping Agent Service Code" := SalesHeader."Exception Ship Agent Serv Code";
         */
    //DE40 FINISH
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnPostUpdateOrderLineOnAfterUpdateInvoicedValues', '', true, true)]
    local procedure "Sales-Post_OnPostUpdateOrderLineOnAfterUpdateInvoicedValues"(var TempSalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header")
    begin
    //TempSalesLine."Shipment Date" := SalesHeader."Posting Date";  //DE35//09.22.23
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeCheckMandatoryHeaderFields', '', true, true)]
    local procedure "Sales-Post_OnBeforeCheckMandatoryHeaderFields"(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
        IsHandled:=True;
        SalesHeader.TestField("Document Type", ErrorInfo.Create());
        SalesHeader.TestField("Sell-to Customer No.", ErrorInfo.Create());
        SalesHeader.TestField("Bill-to Customer No.", ErrorInfo.Create());
        SalesHeader.TestField("Posting Date", ErrorInfo.Create());
        SalesHeader.TestField("Document Date", ErrorInfo.Create());
        //DE37 START
        IF SalesHeader."Document Type" = SalesHeader."Document Type"::Order THEN SalesHeader.TESTFIELD("Order Date");
        //DE37 FINISH
        SalesHeader.TestField("On Hold", '');
    end;
}
