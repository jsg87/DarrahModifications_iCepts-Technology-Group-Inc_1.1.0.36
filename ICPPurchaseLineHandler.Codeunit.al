codeunit 50020 ICPPurchaseLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeVerifyLineTypeForJob', '', true, true)]
    local procedure "Purchase Line_OnBeforeVerifyLineTypeForJob"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        Text012: Label 'Must Not be specified when %1 = %2';
    begin
        //JM6 begin - Added Resource below
        //IF NOT (Type IN [Type::Item,Type::"G/L Account"]) THEN
        IF NOT(PurchaseLine.Type IN[PurchaseLine.Type::Item, PurchaseLine.Type::"G/L Account", PurchaseLine.Type::Resource])THEN PurchaseLine.FIELDERROR(PurchaseLine."Job No.", STRSUBSTNO(Text012, PurchaseLine.FIELDCAPTION(PurchaseLine.Type), PurchaseLine.Type));
        //JM6 End
        IsHandled:=True;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateGenProdPostingGroup', '', true, true)]
    local procedure "Purchase Line_OnBeforeValidateGenProdPostingGroup"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrentFieldNo: Integer; var InHandled: Boolean)
    var
        PurchRecptline: Record "Purch. Rcpt. Line";
        GenProdPostingGrp: Record "Gen. Product Posting Group";
    begin
        Inhandled:=true;
        PurchaseLine.TestStatusOpen();
        if xPurchaseLine."Gen. Prod. Posting Group" <> PurchaseLine."Gen. Prod. Posting Group" then if GenProdPostingGrp.ValidateVatProdPostingGroup(GenProdPostingGrp, PurchaseLine."Gen. Prod. Posting Group")then PurchaseLine.Validate("VAT Prod. Posting Group", GenProdPostingGrp."Def. VAT Prod. Posting Group");
        //DE begin
        IF xPurchaseLine."Gen. Prod. Posting Group" <> PurchaseLine."Gen. Prod. Posting Group" THEN BEGIN
            PurchRecptLine.SETCURRENTKEY("Order No.", "Order Line No.");
            PurchRecptLine.SETRANGE("Order No.", PurchaseLine."Document No.");
            IF PurchRecptLine.FINDSET()THEN REPEAT IF PurchRecptLine."Gen. Prod. Posting Group" <> PurchaseLine."Gen. Prod. Posting Group" THEN BEGIN
                        PurchRecptLine."Gen. Prod. Posting Group":=PurchaseLine."Gen. Prod. Posting Group";
                        PurchRecptLine.MODIFY();
                    END;
                UNTIL PurchRecptLine.NEXT() = 0;
        END;
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnCopyFromItemOnAfterCheck', '', true, true)]
    local procedure "Purchase Line_OnCopyFromItemOnAfterCheck"(var PurchaseLine: Record "Purchase Line"; Item: Record "Item"; CallingFieldNo: Integer)
    begin
        //DE begin
        PurchaseLine."Rev. No.":=Item."Rev. No.";
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterInsertEvent', '', true, true)]
    local procedure "Purchase Line_OnAfterInsertEvent"(var Rec: Record "Purchase Line")
    begin
        //DE begin
        Rec.ItemRefNoToComment();
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Item Reference No.', true, true)]
    local procedure "Purchase Line_OnAfterValidateItemReferenceNo"(var Rec: Record "Purchase Line")
    begin
        //DE begin
        Rec.ItemRefNoToComment();
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'onBeforeUpdateLeadTimeFields', '', true, true)]
    local procedure "Purchase Line_OnBeforeUpdateLeadTimeFields"(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        //DE begin
        IsHandled:=true;
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateRequestedReceiptDate', '', true, true)]
    local procedure "Purchase Line_OnBeforeValidateRequestedReceiptDate"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var CustomCalendarChange: array[2]of Record "Customized Calendar Change"; CurrFieldNo: Integer; var IsHandled: Boolean)
    var
        DateCalc: DateFormula;
    begin
        //DE55 Start
        IsHandled:=true;
        IF FORMAT(PurchaseLine."Lead Time Calculation") = '' THEN EVALUATE(DateCalc, '<0D>')
        ELSE
            DateCalc:=PurchaseLine."Lead Time Calculation";
        IF NOT(COPYSTR(FORMAT(DateCalc), 1, 1)IN['+', '-'])THEN IF EVALUATE(DateCalc, '-' + FORMAT(DateCalc))THEN;
        IF PurchaseLine."Requested Receipt Date" <> 0D THEN PurchaseLine."Requested Shipment Date":=CALCDATE(DateCalc, PurchaseLine."Requested Receipt Date");
    //DE55 Ens     
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidatePromisedReceiptDate', '', true, true)]
    local procedure "Purchase Line_OnBeforeValidateRequestedPromisedDate"(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; xPurchaseLine: Record "Purchase Line")
    begin
        //DE55 Start
        IsHandled:=true;
    //DE55 End
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateLeadTimeCalculation', '', true, true)]
    local procedure "Purchase Line_OnBeforeValidateLeadTimeCalculation"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrentFieldNo: Integer; var InHandled: Boolean)
    var
        DateCalc: DateFormula;
    begin
        //DE55 Start
        InHandled:=true;
        IF FORMAT(PurchaseLine."Lead Time Calculation") = '' THEN EVALUATE(DateCalc, '<0D>')
        ELSE
            DateCalc:=PurchaseLine."Lead Time Calculation";
        IF NOT(COPYSTR(FORMAT(DateCalc), 1, 1)IN['+', '-'])THEN IF EVALUATE(DateCalc, '-' + FORMAT(DateCalc))THEN;
        IF PurchaseLine."Requested Receipt Date" <> 0D THEN PurchaseLine."Requested Shipment Date":=CALCDATE(DateCalc, PurchaseLine."Requested Receipt Date");
        IF FORMAT(PurchaseLine."Actual Shipping Time") = '' THEN PurchaseLine.VALIDATE("Actual Shipping Time", PurchaseLine."Lead Time Calculation");
    //DE55 Ens     
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidatePlannedReceiptDate', '', true, true)]
    local procedure "Purchase Line_OnBeforeValidatePlannedReceiptDate"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrentFieldNo: Integer; TrackingBlocked: Boolean; var InHandled: Boolean)
    begin
        //DE55 Start
        InHandled:=true;
    //DE55 Ens     
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateOrderDate', '', true, true)]
    local procedure "Purchase Line_OnBeforeValidateOrderDate"(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrentFieldNo: Integer; TrackingBlocked: Boolean; IsHandled: Boolean)
    var
        Text018: Label '%1 %2 is earlier than the work date %3.';
    begin
        //DE55 Start
        IsHandled:=true;
        PurchaseLine.TestStatusOpen();
        IF(CurrentFieldNo <> 0) AND (PurchaseLine."Document Type" = "Purchase Document Type"::Order) AND (PurchaseLine."Order Date" < WORKDATE()) AND (PurchaseLine."Order Date" <> 0D)THEN MESSAGE(Text018, PurchaseLine.FIELDCAPTION("Order Date"), PurchaseLine."Order Date", WORKDATE());
    //DE55 End
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeUpdateDates', '', true, true)]
    local procedure "Purchase Line_OnBeforeUpdateDates"(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        //DE55 Start
        IsHandled:=true;
    //DE55 End
    end;
}
