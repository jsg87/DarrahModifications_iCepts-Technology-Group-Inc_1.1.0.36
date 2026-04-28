codeunit 50022 ICPRequisitionLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnBeforeInsertEvent', '', true, true)]
    local procedure "Requisition Line_OOnBeforeInsertEvent"(var Rec: Record "Requisition Line")
    begin
        //DE begin   
        Rec."User ID":=copystr(UserId(), 1, 50);
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnAfterValidateEvent', 'No.', true, true)]
    local procedure "Requisition Line_OnAfterValidateNo"(var Rec: Record "Requisition Line")
    var
        Item: Record Item;
        DistIntegration: Codeunit "Dist. Integration";
        Resource: Record Resource;
    begin
        //DE begin    
        If(rec.Type = "Requisition Line Type"::Item)then if Item.Get(rec."No.")then rec."Rev. No.":=Item."Rev. No.";
        //DE end
        //DE57 start
        EnterReqWkshItemCrossRef(Rec);
        //DE57 stop
        If(rec.Type = "Requisition Line Type"::Resource)then begin
            if Resource.Get(rec."No.")then rec.Description:=Resource.Name;
        end;
    end;
    PROCEDURE EnterReqWkshItemCrossRef(VAR pRequisitionLine: Record "Requisition Line");
    var
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        Item: Record Item;
        Found: Boolean;
    BEGIN
        //DE57 start
        IF(pRequisitionLine.Type = "Requisition Line Type"::Item)THEN BEGIN
            ItemReference.RESET();
            ItemReference.SETRANGE("Item No.", pRequisitionLine."No.");
            ItemReference.SETRANGE("Variant Code", pRequisitionLine."Variant Code");
            ItemReference.SETRANGE("Unit of Measure", pRequisitionLine."Unit of Measure Code");
            ItemReference.SETRANGE("Reference Type", "Item Reference Type"::Vendor);
            ItemReference.SETRANGE("Reference Type No.", pRequisitionLine."Vendor No.");
            ItemReference.SETRANGE("Reference No.", pRequisitionLine."Cross-Reference No.");
            IF ItemReference.FINDFIRST()THEN Found:=TRUE
            ELSE
            BEGIN
                ItemReference.SETRANGE("Reference No.");
                Found:=ItemReference.FINDFIRST();
            END;
            IF Found THEN BEGIN
                pRequisitionLine."Cross-Reference No.":=copystr(ItemReference."Reference No.", 1, 30);
                pRequisitionLine."Unit of Measure (Cross Ref.)":=ItemReference."Unit of Measure";
                pRequisitionLine."Item Reference Type":=ItemReference."Reference Type";
                pRequisitionLine."Cross-Reference Type No.":=ItemReference."Reference Type No.";
                IF ItemReference.Description <> '' THEN BEGIN
                    pRequisitionLine.Description:=ItemReference.Description;
                    pRequisitionLine."Description 2":='';
                END;
            END
            ELSE
            BEGIN
                pRequisitionLine."Cross-Reference No.":='';
                pRequisitionLine."Item Reference Type":=pRequisitionLine."Item Reference Type"::" ";
                pRequisitionLine."Cross-Reference Type No.":='';
                IF pRequisitionLine."Variant Code" <> '' THEN BEGIN
                    ItemVariant.GET(pRequisitionLine."No.", pRequisitionLine."Variant Code");
                    pRequisitionLine.Description:=ItemVariant.Description;
                    pRequisitionLine."Description 2":=ItemVariant."Description 2";
                END
                ELSE
                BEGIN
                    Item.GET(pRequisitionLine."No.");
                    pRequisitionLine.Description:=Item.Description;
                    pRequisitionLine."Description 2":=Item."Description 2";
                END;
            //GetItemTranslation;
            END;
        //DE57 stop
        END;
    end;
}
