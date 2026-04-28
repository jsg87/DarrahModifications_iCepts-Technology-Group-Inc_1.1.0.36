TableExtension 50133 ICPPurchRcptLine extends "Purch. Rcpt. Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Modification (Name) on ""Requested Receipt Date"(Field 5790)".
        //Unsupported feature: Property Insertion (Description) on ""Requested Receipt Date"(Field 5790)".
        //Unsupported feature: Property Modification (Name) on ""Promised Receipt Date"(Field 5791)".
        //Unsupported feature: Property Insertion (Description) on ""Promised Receipt Date"(Field 5791)".
        //Unsupported feature: Property Modification (Name) on ""Lead Time Calculation"(Field 5792)".
        //Unsupported feature: Property Insertion (Description) on ""Lead Time Calculation"(Field 5792)".
        //Unsupported feature: Property Deletion (Editable) on ""Buy-from Vendor No."(Field 2)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
        }
        field(50002; "Inspection Checklist"; Code[20])
        {
            CalcFormula = lookup("Posted Inspection Checklist"."Document No." where("Document No."=field("Document No."), "Document Line No."=field("Line No.")));
            Description = 'DE13 Flow field';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            begin
                if Quantity > 0 then begin
                    Clear(InspecCheckList);
                    InspecCheck.SetRange("Document No.", "Document No.");
                    InspecCheck.SetRange("Document Line No.", "Line No.");
                    //DE62 START
                    if not InspecCheck.FindFirst then begin
                        InspecCheck.Init;
                        InspecCheck."Document No.":="Document No.";
                        InspecCheck."Document Line No.":="Line No.";
                        InspecCheck."Order No.":="Order No.";
                        InspecCheck."Item No.":="No.";
                        InspecCheck."Vendor No.":="Buy-from Vendor No.";
                        InspecCheck."Posting Date":="Posting Date";
                        if InvtSetup.Get then begin
                            InspecCheck."Visual Inspection":=InvtSetup."Quality Assurance Tech.";
                            InspecCheck."Dimensional Inspection":=InvtSetup."Quality Assurance Tech.";
                            InspecCheck."Approval of Disposition":=InvtSetup."Quality Assurance Tech.";
                            InspecCheck."QA Notification":=InvtSetup."Quality Assurance Tech.";
                        end;
                        InspecCheck.Insert(true);
                        if Item.Get("No.")then InspecCheck.CopyLinks(Item);
                        Commit;
                    end;
                    //DE62 FINISH
                    //DE62.1 START
                    if Item.Get("No.")then begin
                        InspecCheck.DeleteLinks;
                        InspecCheck.CopyLinks(Item);
                        Commit;
                    end;
                    //DE62.1 FINISH
                    Page.RunModal(Page::"Posted Inspection Checklist", InspecCheck);
                    CalcFields("Inspection Checklist", "Inspec. Checklist Complete");
                end
                else
                    Message(DE13Text000);
            end;
        }
        field(50003; "Inspec. Checklist Complete"; Boolean)
        {
            CalcFormula = lookup("Posted Inspection Checklist"."Is Complete" where("Document No."=field("Document No."), "Document Line No."=field("Line No.")));
            Description = 'DE35 Flow Field';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Requested Shipment Date"; Date)
        {
            Description = 'DE55';
        }
        field(50005; "Vend Ackn Shipment Date"; Date)
        {
            Description = 'DE55';
        }
        field(50006; "Actual Shipping Time"; DateFormula)
        {
            Description = 'DE55';
        }
        field(50007; "Adj. Ship Date"; Date)
        {
            Description = 'DE55';
        }
        field(50008; "Adj. Delivery Date"; Date)
        {
            Description = 'DE56';
            Editable = false;
        }
        /* modify(Type)
        {
            OptionCaption = ' ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)';
            //Unsupported feature: Property Modification (OptionString) on "Type(Field 5)".
        } */
        modify("No.")
        {
        TableRelation = if(Type=const("G/L Account"))"G/L Account"
        else if(Type=const(Item))Item
        else if(Type=const("Fixed Asset"))"Fixed Asset"
        else if(Type=const("Charge (Item)"))"Item Charge"
        else if(Type=const(Resource))Resource;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;Type,"No.","Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Posting Date",Type,"No.")
    // {
    // }
    }
    var InspecCheckList: Page "Posted Inspection Checklist";
    InspecCheck: Record "Posted Inspection Checklist";
    Item: Record Item;
    InvtSetup: Record "Inventory Setup";
    DE13Text000: label 'Quantity Received is equal to zero';
}
