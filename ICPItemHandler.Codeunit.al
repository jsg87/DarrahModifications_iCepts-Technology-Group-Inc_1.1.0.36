codeunit 50003 ICPItemHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnBeforeValidateEvent', 'Blocked', true, true)]
    local procedure "Item_OnBeforeValidateBlocked"(var Rec: Record "Item"; var xRec: Record "Item"; CurrFieldNo: Integer)
    var
        UserSetup: Record "User Setup";
        DEText005: label 'You do not have permission to unblock an item.  Please contact a supervisor.';
    begin
        //DE15 START
        IF(Rec.Blocked <> xRec.Blocked) AND (Rec.Blocked = FALSE)THEN IF UserSetup.GET(USERID)THEN IF NOT UserSetup."Allow Unblock Item" THEN ERROR(DEText005);
    //DE15 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnAfterValidateEvent', 'Gen. Prod. Posting Group', true, true)]
    local procedure "Item_OnBeforeValidateGenProdPostingGroup"(var Rec: Record "Item"; var xRec: Record "Item"; CurrFieldNo: Integer)
    var
        GenProdPostingGrpT: Record "Gen. Product Posting Group";
    begin
        //IC6.3 01/05/12 Begin
        //IF Manufacturer Code is Blank, Assign a Default Mfg. Code based on Gen. Prod. Posting Group
        IF Rec."Manufacturer Code" = '' THEN IF GenProdPostingGrpT.GET(Rec."Gen. Prod. Posting Group")THEN Rec."Manufacturer Code":=GenProdPostingGrpT."Default Manufacturer Code";
    //IC6.3 01/05/12 End
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnAfterValidateEvent', 'Inventory Value Zero', true, true)]
    local procedure "Item_OnBeforeValidateInventoryValueZero"(var Rec: Record "Item"; var xRec: Record "Item"; CurrFieldNo: Integer)
    var
        UserSetup: Record "User Setup";
        DEText006: label 'You do not have permission to edit this field.  Please contact a supervisor.';
    begin
        //DE61 START
        IF UserSetup.GET(USERID)THEN BEGIN
            IF NOT UserSetup."Allow Edit Inv. Value Zero" THEN ERROR(DEText006);
        END
        ELSE
            ERROR(DEText006);
    //DE61 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnAfterValidateEvent', 'Item Category Code', true, true)]
    local procedure "Item_OnAfterValidateItemCategoryCode"(var Rec: Record "Item"; var xRec: Record "Item"; CurrFieldNo: Integer)
    var
        BinContent: Record "Bin Content";
    begin
        //DE8.1 START
        If Rec."No." <> '' then begin
            BinContent.SETRANGE("Location Code", '1');
            BinContent.SETRANGE("Bin Code", '1-100');
            BinContent.SETRANGE("Item No.", Rec."No.");
            BinContent.SETRANGE("Unit of Measure Code", Rec."Base Unit of Measure");
            IF NOT BinContent.FINDFIRST()THEN BEGIN
                BinContent.VALIDATE("Location Code", '1');
                BinContent.VALIDATE("Bin Code", '1-100');
                BinContent.VALIDATE("Item No.", Rec."No.");
                BinContent.VALIDATE("Unit of Measure Code", Rec."Base Unit of Measure");
                BinContent.Fixed:=TRUE;
                BinContent.VALIDATE(Default, TRUE);
                BinContent.INSERT(TRUE);
            END;
        end;
    //DE8.1 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnBeforeValidateEvent', 'Item Tracking Code', true, true)]
    local procedure "Item_OnBeforeValidateItemTrackingCode"(var Rec: Record "Item"; var xRec: Record "Item"; CurrFieldNo: Integer)
    var
        InventorySetup: Record "Inventory Setup";
    begin
        InventorySetup.get();
        If InventorySetup."Allow Item Tracking Change" then;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnBeforeInsertEvent', '', true, true)]
    local procedure "Item_OnBeforeInsert"(var Rec: Record "Item")
    begin
        Rec."User Id on Insert":=Copystr(UserID, 1, 50);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Item", 'OnBeforeTestNoPurchLinesExist', '', true, true)]
    local procedure "Item_OnBeforeTestNoPurchLinesExist"(Item: Record "Item"; CurrentFieldName: Text[100]; var IsHandled: Boolean)
    var
        UserSetup: Record "User Setup";
    begin
        IsHandled:=false;
        IF UserSetup.GET(USERID)THEN IF UserSetup."Allow remove Item Tracking" THEN IsHandled:=true;
    end;
}
