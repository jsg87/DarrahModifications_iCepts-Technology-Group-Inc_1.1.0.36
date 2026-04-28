Codeunit 50005 "ACC Table Event Management"
{
    trigger OnRun()
    begin
    end;
    var AccFuncLibrary: Codeunit "ACC Function Library";
    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterInsertEvent', '', false, false)]
    local procedure ItemOnAfterInsert(var Rec: Record Item; RunTrigger: Boolean)
    var
        ItemUnitOfMeasureT: Record "Item Unit of Measure";
    begin
        //if it is a new item make sure there is a record in the Item Unit of Measure table for the default base unit of measure
        if not ItemUnitOfMeasureT.Get(Rec."No.", Rec."Base Unit of Measure")then begin
            ItemUnitOfMeasureT.Init;
            ItemUnitOfMeasureT.Validate("Item No.", Rec."No.");
            ItemUnitOfMeasureT.Validate(Code, Rec."Base Unit of Measure");
            ItemUnitOfMeasureT."Qty. per Unit of Measure":=1;
            ItemUnitOfMeasureT.Insert;
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnBeforeInsertEvent', '', false, false)]
    local procedure RecordLinkOnBeforeInsert(var Rec: Record "Record Link"; RunTrigger: Boolean)
    var
        File: File;
        p: Text;
        n: Text;
    begin
        if Rec.URL1 <> '' then begin
            Rec.Created:=CreateDatetime(Today, Time);
            Rec."User ID":=UserId;
            AccFuncLibrary.SplitFilename(Rec.URL1, p, n);
            Rec.Description:=n;
            Rec.Company:=COMPANYNAME;
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'URL1', false, false)]
    local procedure RecordLinkOnAfterValidateURL(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    var
        p: Text;
        n: Text;
    begin
        with Rec do begin
            if URL1 <> '' then begin
                Created:=CreateDatetime(Today, Time);
                "User ID":=UserId;
                AccFuncLibrary.SplitFilename(URL1, p, n);
                Description:=n;
                Company:=COMPANYNAME;
            end;
        end;
    end;
    /* BCUpgrade DRS 
    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'Attach to PO', false, false)]
    local procedure RecordLinkOnAfterValidateAttachPO(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    begin
        Rec."Attach to PO" := AccFuncLibrary.CheckConfidentialDoc(Rec, 'Purchase Order'); //DE21
    end;

    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'Attach to PI', false, false)]
    local procedure RecordLinkOnAfterValidateAttachPI(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    begin
        Rec."Attach to PI" := AccFuncLibrary.CheckConfidentialDoc(Rec, 'Purchase Invoice'); //DE21
    end;

    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'Attach to PQ', false, false)]
    local procedure RecordLinkOnAfterValidateAttachPQ(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    begin
        Rec."Attach to PQ" := AccFuncLibrary.CheckConfidentialDoc(Rec, 'Purchase Quote'); //DE21
    end;

    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'Attach to SO', false, false)]
    local procedure RecordLinkOnAfterValidateAttachSO(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    begin
        Rec."Attach to SO" := AccFuncLibrary.CheckConfidentialDoc(Rec, 'Sales Order'); //DE21
    end;

    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'Attach to SI', false, false)]
    local procedure RecordLinkOnAfterValidateAttachSI(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    begin
        Rec."Attach to SI" := AccFuncLibrary.CheckConfidentialDoc(Rec, 'Sales Invoice'); //DE21
    end;

    [EventSubscriber(ObjectType::Table, Database::"Record Link", 'OnAfterValidateEvent', 'Attach to SQ', false, false)]
    local procedure RecordLinkOnAfterValidateAttachSQ(var Rec: Record "Record Link"; var xRec: Record "Record Link"; CurrFieldNo: Integer)
    begin
        Rec."Attach to SQ" := AccFuncLibrary.CheckConfidentialDoc(Rec, 'Sales Quote'); //DE21
    end; */
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Sell-to Customer No.', false, false)]
    local procedure SalesHeaderOnAfterValidateCustomerNo(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        lvCustomer: Record Customer;
    begin
        if lvCustomer.Get(Rec."Sell-to Customer No.")then begin
            if lvCustomer."Active Status" = lvCustomer."active status"::Inactive then begin
                if Confirm('This selected customer is currently inactive. Would you like to activate them?')then begin
                    lvCustomer."Active Status":=lvCustomer."active status"::Active;
                    lvCustomer.Modify;
                end;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeValidateEvent', 'Buy-from Vendor No.', false, false)]
    local procedure PurchaseHeaderOnAfterValidateVendorNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        lvVendor: Record Vendor;
    begin
        if lvVendor.Get(Rec."Buy-from Vendor No.")then begin
            if lvVendor."Active Status" = lvVendor."active status"::Inactive then begin
                if Confirm('This selected vendor is currently inactive. Would you like to activate them?')then begin
                    lvVendor."Active Status":=lvVendor."active status"::Active;
                    lvVendor.Modify;
                end;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure SalesLineOnValidateItemNo(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        RecLink: Record "Record Link";
        RecRef: RecordRef;
        RecHeader: Record "Sales Header";
    begin
    /* BCUpgrade DRS
         if RecHeader.Get(Rec."Document Type", Rec."Document No.") then begin
             if Rec.Type = Rec.Type::Item then begin
                 if Item.Get(Rec."No.") then begin
                     RecRef.GetTable(Item);
                     RecLink.SetRange("Record ID", RecRef.RecordId);
                     case RecHeader."Document Type" of
                         RecHeader."document type"::Quote:
                             RecLink.SetRange("Attach to SQ", true);
                         RecHeader."document type"::Order:
                             RecLink.SetRange("Attach to SO", true);
                         RecHeader."document type"::Invoice:
                             RecLink.SetRange("Attach to SI", true);
                     end;

                     if RecLink.FindSet then begin
                         repeat
                             if RecLink."Attach to SI" or RecLink."Attach to SO" or RecLink."Attach to SQ" then
                                 AccFuncLibrary.TransferLink(RecLink, RecHeader."Document Type", RecHeader."No.", 36);
                         until RecLink.Next = 0;
                     end;
                 end;
             end;
         end; */
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure PurchaseLineOnValidateItemNo(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        RecLink: Record "Record Link";
        RecRef: RecordRef;
        RecHeader: Record "Purchase Header";
    begin
    /* BCUpgrade DRS 
         if RecHeader.Get(Rec."Document Type", Rec."Document No.") then begin
             if Rec.Type = Rec.Type::Item then begin
                 if Item.Get(Rec."No.") then begin
                     RecRef.GetTable(Item);
                     RecLink.SetRange("Record ID", RecRef.RecordId);
                     case RecHeader."Document Type" OF
                         RecHeader."document type"::Quote:
                             RecLink.SetRange("Attach to PQ", true);
                         RecHeader."document type"::Order:
                             RecLink.SetRange("Attach to PO", true);
                         RecHeader."document type"::Invoice:
                             RecLink.SetRange("Attach to PI", true);
                     end;

                     if RecLink.FindSet then begin
                         repeat
                             if RecLink."Attach to PI" or RecLink."Attach to PO" or RecLink."Attach to PQ" then
                                 AccFuncLibrary.TransferLink(RecLink, RecHeader."Document Type", RecHeader."No.", 38);
                         until RecLink.Next = 0;
                     end;
                 end;
             end;
         end; */
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Requested Receipt Date', false, false)]
    local procedure PurchHeadOnAfterValidateReqRcptDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec."Requested Receipt Date" <> xRec."Requested Receipt Date" then Rec.Validate("Expected Receipt Date", Rec."Requested Receipt Date");
    end;
}
