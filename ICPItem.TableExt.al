TableExtension 50109 ICPItem extends Item
{
    fields
    {
        //Unsupported feature: Property Modification (Name) on ""Vendor Item No."(Field 32)".
        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 32)".
        //Unsupported feature: Property Insertion (Description) on ""Vendor Item No."(Field 32)".
        //Unsupported feature: Property Modification (CalcFormula) on ""Qty. on Job Order"(Field 1001)".
        //Unsupported feature: Property Insertion (Description) on ""Item Category Code"(Field 5702)".
        //Unsupported feature: Property Insertion (Description) on ""Item Tracking Code"(Field 6500)".
        field(50000; "User Id on Insert"; Code[50])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; "Rev. No."; Code[5])
        {
            Description = 'DE';

            trigger OnValidate()
            begin
            /*  BUUpgrade DRS 
                 if "Rev. No." <> xRec."Rev. No." then begin
                      ItemPlanningT.SetRange(Type, ItemPlanningT.Type::Item);
                      ItemPlanningT.SetRange("No.", "No.");
                      if ItemPlanningT.FindSet then
                          repeat
                              ItemPlanningT."Rev. No." := "Rev. No.";
                              ItemPlanningT.Modify;
                          until ItemPlanningT.Next = 0;
                  end; */
            end;
        }
        field(50002; "Purchasing Class"; Code[20])
        {
            Description = 'DE';
        }
        field(50003; "Router Type"; Option)
        {
            Description = 'DE';
            OptionCaption = 'Item ,Assembly,Manufacturing';
            OptionMembers = Item, Assembly, Manufacturing;
        }
        field(50004; "Ext. Text Exists"; Boolean)
        {
            CalcFormula = exist("Extended Text Line" where("Table Name"=const(Item), "No."=field("No.")));
            Caption = 'Ext. Text Exists';
            Description = 'DE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "Requisition Category"; Text[10])
        {
            Description = 'DE';
        }
        field(50006; "Test Required"; Boolean)
        {
            Description = 'DE53';
        }
        field(50010; "Qty. to Pick on Sales Order"; Decimal)
        {
        /* BCUPdate DRS 
            CalcFormula = sum("Sales Line"."Qty. to Pick (Base)" where("Document Type" = const(Order),
                                                                        Type = const(Item),
                                                                        "No." = field("No."),
                                                                        "Location Code" = field("Location Filter"),
                                                                        "Variant Code" = field("Variant Filter")));
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField; */
        }
        field(50011; "Eng. Description"; Text[50])
        {
            Description = 'DE';
        }
        field(50012; "Description 4"; Text[50])
        {
            Description = 'DE';
        }
        field(50013; "Nameplate Selection"; Option)
        {
            Caption = 'Nameplate Selection';
            Description = 'DE66';
            OptionCaption = 'No Label,Item No.,Assembled By,SN Bar Code';
            OptionMembers = "No Label", "Item No.", "Assembled By", "SN Bar Code";
        }
        field(50020; "Qty. on Sales Quote"; Decimal)
        {
            CalcFormula = sum("Sales Line"."Quantity (Base)" where("Document Type"=const(Quote), Type=const(Item), "No."=field("No."), "Shortcut Dimension 1 Code"=field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code"=field("Global Dimension 2 Filter"), "Location Code"=field("Location Filter"), "Drop Shipment"=field("Drop Shipment Filter"), "Variant Code"=field("Variant Filter"), "Shipment Date"=field("Date Filter")));
            Caption = 'Qty. on Sales Quote';
            DecimalPlaces = 0: 5;
            Description = 'DE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50050; "Temp Unblocked"; Boolean)
        {
            Description = 'CCSI - Unblocked until after inventory qty import';
        }
        field(50051; "Engineering Approved"; Boolean)
        {
            Description = 'DE52';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // 
    // //Unsupported feature: Deletion (KeyCollection) on ""Vendor Item No.","Vendor No."(Key)".
    // 
    // key(Key1;"MFG Item No.","Vendor No.")
    // {
    // }
    //BCUpdate DRS -- not a clean way to do this...and it doesn't make sense.
    //Unsupported feature: Code Modification on ""Item Tracking Code"(Field 6500).OnValidate".
    //trigger OnValidate()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
        IF "Item Tracking Code" <> '' THEN
          TESTFIELD(Type,Type::Inventory);
        IF "Item Tracking Code" = xRec."Item Tracking Code" THEN
          EXIT;

        IF NOT ItemTrackingCode.GET("Item Tracking Code") THEN
          CLEAR(ItemTrackingCode);

        IF NOT ItemTrackingCode2.GET(xRec."Item Tracking Code") THEN
          CLEAR(ItemTrackingCode2);

        IF (ItemTrackingCode."SN Specific Tracking" <> ItemTrackingCode2."SN Specific Tracking") OR
           (ItemTrackingCode."Lot Specific Tracking" <> ItemTrackingCode2."Lot Specific Tracking")
        THEN
          TestNoEntriesExist(FIELDCAPTION("Item Tracking Code"));

        IF "Costing Method" = "Costing Method"::Specific THEN BEGIN
          TestNoEntriesExist(FIELDCAPTION("Item Tracking Code"));

          TESTFIELD("Item Tracking Code");

          ItemTrackingCode.GET("Item Tracking Code");
          IF NOT ItemTrackingCode."SN Specific Tracking" THEN
            ERROR(
              Text018,
              ItemTrackingCode.FIELDCAPTION("SN Specific Tracking"),
              FORMAT(TRUE),ItemTrackingCode.TABLECAPTION,ItemTrackingCode.Code,
              FIELDCAPTION("Costing Method"),"Costing Method");
        END;

        TestNoOpenDocumentsWithTrackingExist;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
        //DE
        InvtSetup.GET;
        IF NOT InvtSetup."Allow Item Tracking Change" THEN BEGIN
        //DE
          IF "Item Tracking Code" <> '' THEN
            TESTFIELD(Type,Type::Inventory);
          IF "Item Tracking Code" = xRec."Item Tracking Code" THEN
            EXIT;

          IF NOT ItemTrackingCode.GET("Item Tracking Code") THEN
            CLEAR(ItemTrackingCode);

          IF NOT ItemTrackingCode2.GET(xRec."Item Tracking Code") THEN
            CLEAR(ItemTrackingCode2);

          IF (ItemTrackingCode."SN Specific Tracking" <> ItemTrackingCode2."SN Specific Tracking") OR
             (ItemTrackingCode."Lot Specific Tracking" <> ItemTrackingCode2."Lot Specific Tracking")
          THEN
            TestNoEntriesExist(FIELDCAPTION("Item Tracking Code"));

          IF "Costing Method" = "Costing Method"::Specific THEN BEGIN
            TestNoEntriesExist(FIELDCAPTION("Item Tracking Code"));

            TESTFIELD("Item Tracking Code");

            ItemTrackingCode.GET("Item Tracking Code");
            IF NOT ItemTrackingCode."SN Specific Tracking" THEN
              ERROR(
                Text018,
                ItemTrackingCode.FIELDCAPTION("SN Specific Tracking"),
                FORMAT(TRUE),ItemTrackingCode.TABLECAPTION,ItemTrackingCode.Code,
                FIELDCAPTION("Costing Method"),"Costing Method");
          END;
        //DE
        END;
        //DE

        TestNoOpenDocumentsWithTrackingExist;
        */
    //end;
    }
}
