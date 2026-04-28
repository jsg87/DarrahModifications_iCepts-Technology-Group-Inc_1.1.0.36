codeunit 50027 ICPSalesHeaderHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidateSellToCustomerNoOnBeforeCheckBlockedCustOnDocs', '', true, true)]
    local procedure "Sales Header_OnValidateSellToCustomerNoOnBeforeCheckBlockedCustOnDocs"(var SalesHeader: Record "Sales Header"; var Cust: Record "Customer"; var IsHandled: Boolean)
    var
        DEText001: label 'Customer %1 has been blocked.  Check the Customer comments for reason.';
        DEText006: label 'Customer %1 must go through approval process.';
    begin
        IsHandled:=true;
        //DE begin
        //Cust.CheckBlockedCustOnDocs(Cust,"Document Type",FALSE,FALSE);
        Cust.CheckBlockedCustOnDocsDE(Cust, SalesHeader."Document Type", FALSE, FALSE);
        //DE end
        //DE49 START
        IF SalesHeader."Document Type" <> SalesHeader."Document Type"::Quote THEN IF Cust."Quote Only" THEN ERROR(DEText006, Cust."No.");
        //DE49 FINISH
        //DE46 START
        //"Sell-to Contact" := Cust."AP Contact";
        SalesHeader."Sell-to Contact":=Cust."Buyer Contact Name";
    //DE46 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeCheckCreditLimit', '', true, true)]
    local procedure "Sales Header_OnBeforeCheckCreditLimit"(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        CustCheckCreditLimit: Codeunit "ICPCustCheckCrLimit";
    begin
        //DE2
        IsHandled:=true;
        CustCheckCreditLimit.SalesHeaderCheck(SalesHeader)end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidateBillToCustomerNoOnBeforeCheckBlockedCustOnDocs', '', true, true)]
    local procedure "Sales Header_OnValidateBillToCustomerNoOnBeforeCheckBlockedCustOnDocs"(var SalesHeader: Record "Sales Header"; var Cust: Record "Customer"; var IsHandled: Boolean)
    var
        DEText006: label 'Customer %1 must go through approval process.';
    begin
        IsHandled:=true;
        //DE begin
        //Cust.CheckBlockedCustOnDocs(Cust,"Document Type",FALSE,FALSE);
        Cust.CheckBlockedCustOnDocsDE(Cust, SalesHeader."Document Type", FALSE, FALSE);
        //DE end
        //DE49 START
        IF SalesHeader."Document Type" <> SalesHeader."Document Type"::Quote THEN IF Cust."Quote Only" THEN ERROR(DEText006, Cust."No.");
        //DE49 FINISH
        //DE3
        SalesHeader.VALIDATE("Salesperson 2", Cust."Salesperson 2");
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterCopyShipToCustomerAddressFieldsFromShipToAddr', '', true, true)]
    local procedure "Sales Header_OnAfterCopyShipToCustomerAddressFieldsFromShipToAddr"(var SalesHeader: Record "Sales Header"; ShipToAddress: Record "Ship-to Address"; xSalesHeader: Record "Sales Header")
    var
        CustShipAgent: Record "Customer Shipping Agent";
    begin
        //DE begin
        //DE3
        if ShipToAddress.Get(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code")then begin
            SalesHeader.VALIDATE("Salesperson Code", ShipToAddress."Salesperson 1");
            SalesHeader.VALIDATE("Salesperson 2", ShipToAddress."Salesperson 2");
        end;
        //DE4
        IF CustShipAgent.GET(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code", SalesHeader."Shipping Agent Code")THEN SalesHeader."Cust. Shipping Acct. No.":=CustShipAgent."Account No."
        ELSE
        BEGIN
            IF CustShipAgent.GET(SalesHeader."Sell-to Customer No.", '', SalesHeader."Shipping Agent Code")THEN SalesHeader."Cust. Shipping Acct. No.":=CustShipAgent."Account No."
            ELSE
                SalesHeader."Cust. Shipping Acct. No.":='';
        END;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterCopyShipToCustomerAddressFieldsFromCustomer', '', true, true)]
    local procedure "Sales Header_OnAfterCopyShipToCustomerAddressFieldsFromCustomer"(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header")
    var
        CustShipAgent: Record "Customer Shipping Agent";
    begin
        //DE begin
        //DE3
        SalesHeader.VALIDATE("Salesperson Code", SalesHeader."Salesperson Code");
        SalesHeader.VALIDATE("Salesperson 2", SalesHeader."Salesperson 2");
        //DE4
        IF CustShipAgent.GET(SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code", SalesHeader."Shipping Agent Code")THEN SalesHeader."Cust. Shipping Acct. No.":=CustShipAgent."Account No."
        ELSE
            SalesHeader."Cust. Shipping Acct. No.":='';
    //end DE4
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Order Date', true, true)]
    local procedure "Sales Header_OnAfterValidateOrderDate"(var Rec: Record "Sales Header")
    begin
        //DE6.2 begin
        //UpdateSalesLines2(FIELDCAPTION("Order Date"),CurrFieldNo <> 0);    
        rec.UpdateSalesLinesByFieldNo(rec.FieldNo(Rec."Order Date"), False);
    //DE6.2 end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Salesperson Code', true, true)]
    local procedure "Sales Header_OnAfterValidateSalespersonCode"(var Rec: Record "Sales Header"; var xrec: Record "Sales Header")
    var
        Salesperson: Record "Salesperson/Purchaser";
        ShipToAddr: Record "Ship-to Address";
        UserSetup: Record "User Setup";
        DEText000: label 'You do not have permission to edit the Salesperson field.';
        DEText002: label 'Salesperson %1 has been changed in the header but not the lines. \You will need to manually change the lines.';
    begin
        //DE
        //IF rec.CurrFieldNo = FieldNo(rec."Salesperson Code") THEN
        IF(xRec."Salesperson Code" <> rec."Salesperson Code")THEN BEGIN
            IF UserSetup.GET(USERID)THEN BEGIN
                IF UserSetup."Edit Posted Salesperson(s)" = FALSE THEN ERROR(DEText000);
            END
            ELSE
                ERROR(DEText000);
        //DE 042412 - Moved code down
        //IF Salesperson.GET("Salesperson Code") THEN
        //  "Salesperson 1 Comm." := Salesperson."Commission %";
        END;
        //DE 042412 start
        IF(xRec."Salesperson Code" <> rec."Salesperson Code") AND (rec."Salesperson Code" <> '')THEN BEGIN
            IF Salesperson.GET(rec."Salesperson Code")THEN rec."Salesperson 1 Comm.":=Salesperson."Commission %";
        END;
        //DE finish
        IF rec."Salesperson Code" = '' THEN rec."Salesperson 1 Comm.":=0;
        IF rec.SalesLinesExist THEN MESSAGE(DEText002, '1');
    //end DE3
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeValidateExternalDocumentNo', '', true, true)]
    local procedure "Sales Header_OnBeforeValidateExternalDocumentNo"(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        lSalesHeader: Record "Sales Header";
        DEText003: label 'The same Customer PO No. was used on Sales Order %1. \';
        DEText004: label 'Do you want to continue, keeping the same number?';
    begin
        //DE 07/21/11 begin
        IF SalesHeader."External Document No." <> '' THEN BEGIN
            lSalesHeader.SETRANGE("Document Type", SalesHeader."Document Type");
            lSalesHeader.SETFILTER("No.", '<>%1', SalesHeader."No.");
            lSalesHeader.SETRANGE("Bill-to Customer No.", SalesHeader."Bill-to Customer No.");
            lSalesHeader.SETRANGE("External Document No.", SalesHeader."External Document No.");
            IF not lSalesHeader.IsEmpty THEN IF NOT CONFIRM(DEText003 + DEText004, FALSE, SalesHeader."No.")THEN SalesHeader."External Document No.":=xSalesHeader."External Document No.";
        END;
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Payment Method Code', true, true)]
    local procedure "Sales Header_OnAfterValidatePaymentMethodCode"(var rec: Record "Sales Header")
    begin
        //DE12
        IF rec."Document Type" <> rec."Document Type"::Quote THEN rec.CheckPaymentMethod(rec."Payment Method Code", rec."Bill-to Customer No.");
    //DE12
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Shipping Agent Code', true, true)]
    local procedure "Sales Header_OnAfterValidateShippingAgentCode"(var rec: Record "Sales Header")
    var
        CustShipAgent: Record "Customer Shipping Agent";
    begin
        //DE4
        IF CustShipAgent.GET(rec."Sell-to Customer No.", rec."Ship-to Code", rec."Shipping Agent Code")THEN rec."Cust. Shipping Acct. No.":=CustShipAgent."Account No."
        ELSE
            rec."Cust. Shipping Acct. No.":='';
    //end DE4
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Shipping Advice', true, true)]
    local procedure "Sales Header_OnAfterValidateShipping Advice"(var rec: Record "Sales Header")
    var
        CustShipAgent: Record "Customer Shipping Agent";
    begin
        //DE6.1 START
        // UpdateSalesLines(FIELDCAPTION("Shipping Advice"),FALSE);
        rec.UpdateSalesLinesByFieldNo(rec.FieldNo(Rec."Shipping Advice"), False);
    //DE6.1 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterInsertEvent', '', true, true)]
    local procedure "Sales Header_OnAfterInsertEvent"(var Rec: Record "Sales Header")
    begin
        // DE
        rec."User Id on Insert":=USERID;
    //
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnUpdateSalesLinesByFieldNoOnBeforeSalesLineModify', '', true, true)]
    local procedure "Sales Header_OnUpdateSalesLinesByFieldNoOnBeforeSalesLineModify"(var SalesLine: Record "Sales Line"; ChangedFieldNo: Integer; CurrentFieldNo: Integer)
    begin
        //DE6.1
        //  if (SalesHeader.FIELDCAPTION(SalesHeader."Shipping Advice")) then
        IF SalesLine."No." <> '' THEN SalesLine.VALIDATE("Shipping Advice", SalesLine."Shipping Advice");
    //DE6.1
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterUpdateSellToCont', '', true, true)]
    local procedure "Sales Header_OnAfterUpdateSellToCont"(var SalesHeader: Record "Sales Header"; Customer: Record "Customer"; Contact: Record "Contact"; HideValidationDialog: Boolean)
    begin
        //"Sell-to Contact" := Cust."AP Contact";  DE46
        SalesHeader."Sell-to Contact":=Customer."Buyer Contact Name";
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterUpdateSellToCust', '', true, true)]
    local procedure "Sales Header_OnAfterUpdateSellToCust"(var SalesHeader: Record "Sales Header"; Contact: Record "Contact")
    var
        Customer: record Customer;
    begin
        //DE46 START
        //"Sell-to Contact" := Customer.."AP Contact"
        If Customer.Get(SalesHeader."Sell-to Customer No.")Then SalesHeader."Sell-to Contact":=Customer."Buyer Contact Name" //DE46 FINISH
 end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterUpdateShipToAddress', '', true, true)]
    local procedure "Sales Header_OnAfterUpdateShipToAddress"(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer)
    var
        Location: Record Location;
        CompanyInfo: Record "Company Information";
    begin
        //DE35
        If SalesHeader.IsCreditDocType()then IF((SalesHeader."Document Type" = SalesHeader."Document Type"::"Return Order") OR (SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo")) AND (SalesHeader."Orig. Ship-to Code" = '')THEN iF Location.GET(SalesHeader."Location Code")then begin
                    SalesHeader."Orig. Ship-to Name":=Location.Name;
                    SalesHeader."Orig. Ship-to Name 2":=Location."Name 2";
                    SalesHeader."Orig. Ship-to Address":=Location.Address;
                    SalesHeader."Orig. Ship-to Address 2":=Location."Address 2";
                    SalesHeader."Orig. Ship-to City":=Location.City;
                    SalesHeader."Orig. Ship-to Post Code":=Location."Post Code";
                    SalesHeader."Orig. Ship-to County":=Location.County;
                    SalesHeader."Orig. Ship-to Country Code":=Location."Country/Region Code";
                    SalesHeader."Orig. Ship-to Contact":=Location.Contact;
                end
                else //DE35
 IF((SalesHeader."Document Type" = SalesHeader."Document Type"::"Return Order") OR (SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo")) AND (SalesHeader."Orig. Ship-to Code" = '')THEN BEGIN
                        SalesHeader."Orig. Ship-to Name":=CompanyInfo."Ship-to Name";
                        SalesHeader."Orig. Ship-to Name 2":=CompanyInfo."Ship-to Name 2";
                        SalesHeader."Orig. Ship-to Address":=CompanyInfo."Ship-to Address";
                        SalesHeader."Orig. Ship-to Address 2":=CompanyInfo."Ship-to Address 2";
                        SalesHeader."Orig. Ship-to City":=CompanyInfo."Ship-to City";
                        SalesHeader."Orig. Ship-to Post Code":=CompanyInfo."Ship-to Post Code";
                        SalesHeader."Orig. Ship-to County":=CompanyInfo."Ship-to County";
                        SalesHeader."Orig. Ship-to Country Code":=CompanyInfo."Ship-to Country/Region Code";
                        SalesHeader."Orig. Ship-to Contact":=CompanyInfo."Ship-to Contact";
                    END;
    //end DE35
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeUpdateSalesLinesByFieldNo', '', true, true)]
    local procedure "Sales Header_OnBeforeUpdateSalesLinesByFieldNo"(var SalesHeader: Record "Sales Header"; ChangedFieldNo: Integer; var AskQuestion: Boolean; var IsHandled: Boolean; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer)
    begin
        If Format(ChangedFieldNo) = SalesHeader.FieldCaption("Shipment Date")then IsHandled:=true;
    end;
    /*  Commentout
        [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterInsertEvent', '', false, False)]
        local procedure onAfterInsertSalesHeader
        (
            var Rec: Record "Sales Header"
        )
        Begin
            //RFM10366 - populate Sales Header Comments 10.5.23 dxd
            rec.CreateSalesHeaderCommments(Rec);

        end;
    */
    //// 11.16.23 Populate SO Header Comment
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterSelltoCustomerNoOnAfterValidate', '', true, true)]
    local procedure "Sales Header_OnAfterSelltoCustomerNoOnAfterValidate"(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header")
    begin
        //RFM10366 - populate Sales Header Comments 11.16.23 
        if SalesHeader."Sell-to Customer No." <> xSalesHeader."Sell-to Customer No." then SalesHeader.CreateSalesHeaderCommments(SalesHeader);
    end;
}
