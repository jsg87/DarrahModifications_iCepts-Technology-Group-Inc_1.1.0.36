codeunit 50014 ICPSalesLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', false, False)]
    local procedure onAfterSalesLineQuantity(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        CompPrice: Decimal;
        DE23Text001: label 'Warning - The Cost of this Item is %1.  The price should be a minimum of %2.';
    begin
        //DE68 START
        IF(rec.Type = "Sales Line Type"::Item) and (rec."Unit Price" <> 0) AND (CurrFieldNo <> 0)THEN BEGIN
            rec.GetItem;
            CompPrice:=ROUND((Item."Last Direct Cost" * 0.15) + Item."Last Direct Cost");
            IF CompPrice > rec."Unit Price" THEN BEGIN
                MESSAGE(DE23Text001, Item."Last Direct Cost", CompPrice);
                rec."Unit Price Warn. User ID":=copystr(USERID(), 1, 50);
                rec."Unit Price Warn. Date":=WORKDATE();
            END;
        END;
    //DEDE68 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', false, False)]
    local procedure onAfterSalesLineNo_Validate(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        //DE begin
        Rec.validate("Requested Shipment Date") //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Requested Delivery Date', false, False)]
    local procedure onAfterSalesLineRequestedDeliveryDateValidate(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        //DE begin
        Rec.validate("Requested Shipment Date") //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Promised Delivery Date', false, False)]
    local procedure onAfterSalesLinePromisedDeliveryDateValidate(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        //DE begin
        Rec.validate("Requested Shipment Date") //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Job No.', false, False)]
    local procedure onAfterSalesLineJobNoValidate(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
    begin
        //DE begin
        IF rec."Job No." <> '' THEN rec.VALIDATE("Job Task No.", '1410')
        ELSE
            rec.VALIDATE("Job Task No.", '');
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Inv. Discount Amount', false, False)]
    local procedure onAfterSalesLineInvoiceDiscountAmtValidate(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
    begin
        //DE6 begin
        rec.TestStatusOpen();
        rec.TESTFIELD(Quantity);
        IF ROUND(rec.Quantity * rec."Unit Price", 0.01) <> 0 THEN rec."Inv. Discount %":=ROUND(rec."Inv. Discount Amount" / ROUND(rec.Quantity * rec."Unit Price", 0.01) * 100, 0.001)
        ELSE
            rec."Inv. Discount %":=0;
    //DE6 end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Item Reference No.', true, true)]
    local procedure "Sales Line_OnAfterValidateItemReferenceNo"(var Rec: Record "Sales Line")
    begin
        //DE begin
        Rec.ItemReferNoToComment();
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInsertEvent', '', true, true)]
    local procedure "Sales Line_OnAfterInsertEvent"(var Rec: Record "Sales Line")
    begin
        //DE begin
        Rec.ItemReferNoToComment();
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterAssignGLAccountValues', '', true, true)]
    local procedure "Sales Line_OnAfterAssignGLAccountValues"(var SalesLine: Record "Sales Line"; GLAccount: Record "G/L Account"; SalesHeader: Record "Sales Header")
    begin
        //DE begin
        SalesLine."Posting Group":=GLAccount."Inventory Posting Group";
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterCopyFromItem', '', true, true)]
    local procedure "Sales Line_OnAfterCopyFromItem"(var SalesLine: Record "Sales Line"; Item: Record Item; CurrentFieldNo: Integer; xSalesLine: Record "Sales Line")
    begin
        //DE begin
        SalesLine."Rev. No.":=Item."Rev. No.";
        SalesLine."Router Type":=Item."Router Type";
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterAssignResourceValues', '', true, true)]
    local procedure "Sales Line_OnAfterAssignResourceValues"(var SalesLine: Record "Sales Line"; Resource: Record Resource; SalesHeader: Record "Sales Header")
    begin
        //DE begin
        SalesLine."Posting Group":=Resource."Inventory Posting Group";
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterShowNonStock', '', true, true)]
    local procedure "Sales Line_OnAfterShowNonStock"(var SalesLine: Record "Sales Line"; NonstockItem: Record "Nonstock Item")
    begin
        NonstockItem.TESTFIELD("Def. Gen. Prod. Posting Group"); //Added by CC 05/25/11
        NonstockItem.TESTFIELD("Def. Inventory Posting Group"); //Added by CC 05/25/11
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterUpdateDates', '', true, true)]
    local procedure "Sales Line_OnAfterUpdateDates"(var SalesLine: Record "Sales Line")
    begin
        //DE34 START
        SalesLine.VALIDATE("Requested Shipment Date");
    //DE34 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeSetDefaultQuantity', '', true, true)]
    local procedure "Sales Line_OnBeforeSetDefaultQuantity"(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        IsHandled:=true;
        If SalesSetup.Get()then If SalesLine.Type = "Sales Line Type"::Item then if SalesSetup."Default Quantity to Ship" = SalesSetup."Default Quantity to Ship"::Blank then if(SalesLine."Document Type" = "Sales Document Type"::Order) or (SalesLine."Document Type" = "sales Document Type"::Quote)then begin
                        SalesLine."Qty. to Ship":=0;
                        SalesLine."Qty. to Ship (Base)":=0;
                        SalesLine."Qty. to Invoice":=0;
                        SalesLine."Qty. to Invoice (Base)":=0;
                    end
                    else if SalesLine."Document Type" = "Sales Document Type"::"Return Order" then begin
                            SalesLine."Return Qty. to Receive":=0;
                            SalesLine."Return Qty. to Receive (Base)":=0;
                            SalesLine."Qty. to Invoice":=0;
                            SalesLine."Qty. to Invoice (Base)":=0;
                        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInitHeaderDefaults', '', true, true)]
    local procedure "Sales Line_OnAfterInitHeaderDefaults"(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; xSalesLine: Record "Sales Line")
    var
    begin
        //DE3
        SalesLine."Salesperson 1 Code":=copystr(SalesHeader."Salesperson Code", 1, 10);
        SalesLine."Salesperson 1 Comm.":=SalesHeader."Salesperson 1 Comm.";
        SalesLine."Salesperson 2 Code":=copystr(SalesHeader."Salesperson 2", 1, 10);
        SalesLine."Salesperson 2 Comm.":=SalesHeader."Salesperson 2 Comm.";
        //end DE3
        //DE18
        SalesLine."Order Date":=SalesHeader."Order Date";
        //end DE18
        //DE6.1
        SalesLine."Shipping Advice":=SalesHeader."Shipping Advice";
    //
    end;
}
