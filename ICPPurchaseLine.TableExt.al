TableExtension 50114 ICPPurchaseLine extends "Purchase Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".
        //Unsupported feature: Property Insertion (Description) on ""Vendor Item No."(Field 70)".
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Modification (Name) on ""Requested Receipt Date"(Field 5790)".
        //Unsupported feature: Property Insertion (Description) on ""Requested Receipt Date"(Field 5790)".
        //Unsupported feature: Property Modification (Name) on ""Promised Receipt Date"(Field 5791)".
        //Unsupported feature: Property Insertion (Description) on ""Promised Receipt Date"(Field 5791)".
        //Unsupported feature: Property Modification (Name) on ""Lead Time Calculation"(Field 5792)".
        //Unsupported feature: Property Insertion (Description) on ""Lead Time Calculation"(Field 5792)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; Disposition; Code[10])
        {
            Description = 'DE11';
            TableRelation = "Return Attributes".Code where("Item Attribute"=const(Disposition));
        }
        field(50002; "Inspection Checklist"; Code[20])
        {
            CalcFormula = lookup("Inspection Checklist"."Document No." where("Document No."=field("Document No."), "Document Line No."=field("Line No.")));
            Caption = 'Inspection Checklist';
            Description = 'DE13 Flow field';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            var
                InspecCheck: Record "Inspection Checklist";
                InvtSetup: Record "Inventory Setup";
                Item: Record Item;
                DE13Text000: label 'Quantity has been fully received.';
            begin
                //DE13 START
                if "Outstanding Quantity" > 0 then begin
                    InspecCheck.SetRange("Document No.", "Document No.");
                    InspecCheck.SetRange("Document Line No.", "Line No.");
                    if not InspecCheck.FindFirst then begin
                        InspecCheck.Init;
                        InspecCheck."Document No.":="Document No.";
                        InspecCheck."Document Line No.":="Line No.";
                        //DE62 START
                        if InvtSetup.Get then begin
                            InspecCheck."Visual Inspection":=InvtSetup."Quality Assurance Tech.";
                            InspecCheck."Dimensional Inspection":=InvtSetup."Quality Assurance Tech.";
                            InspecCheck."Approval of Disposition":=InvtSetup."Quality Assurance Tech.";
                            InspecCheck."QA Notification":=InvtSetup."Quality Assurance Tech.";
                        end;
                        //DE62 FINISH
                        InspecCheck.Insert(true);
                        GetItem;
                        InspecCheck.CopyLinks(Item);
                        Commit;
                    end;
                    if ISSERVICETIER()then Page.RunModal(Page::"Inspection Checklist", InspecCheck)
                    else
                        Page.RunModal(Page::"Inspection Checklist", InspecCheck);
                    CalcFields("Inspection Checklist");
                end
                else
                    Message(DE13Text000);
                if "Outstanding Quantity" > 0 then if InspecCheck.FindFirst then if(InspecCheck.Disposition = InspecCheck.Disposition::"Returned for Rework (Explain Below)") or (InspecCheck.Disposition = InspecCheck.Disposition::"Rejected (Explain Below)")then begin
                            if InvtSetup.Get then if("Location Code" <> InvtSetup."Quality Assurance Location") and (InvtSetup."Quality Assurance Location" <> '')then "Location Code":=InvtSetup."Quality Assurance Location"; //No validate done here-for receiving use only-no price update
                        end;
                CalcFields("Inspec. Checklist Complete"); //DE35
            //DE13 FINISH
            end;
        }
        field(50003; "Inspec. Checklist Complete"; Boolean)
        {
            CalcFormula = lookup("Inspection Checklist"."Is Complete" where("Document No."=field("Document No."), "Document Line No."=field("Line No.")));
            Caption = 'Inspec. Checklist Complete';
            Description = 'DE35 Flow Field';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Requested Shipment Date"; Date)
        {
            Caption = 'Requested Shipment Date';
            Description = 'DE55';
            Editable = false;
        }
        field(50005; "Vend Ackn Shipment Date"; Date)
        {
            Caption = 'Vend Ackn Shipment Date';
            Description = 'DE55';

            trigger OnValidate()
            var
                DateCalc: DateFormula;
            begin
                //DE55 START
                if Format("Actual Shipping Time") = '' then Evaluate(DateCalc, '<0D>')
                else
                    DateCalc:="Actual Shipping Time";
                if not(CopyStr(Format(DateCalc), 1, 1)in['+', '-'])then if Evaluate(DateCalc, '+' + Format(DateCalc))then;
                if "Vend Ackn Shipment Date" <> 0D then Rec."Promised Receipt Date":=CalcDate(DateCalc, "Vend Ackn Shipment Date");
            end;
        }
        field(50006; "Actual Shipping Time"; DateFormula)
        {
            Caption = 'Actual Shipping Time';
            Description = 'DE55';

            trigger OnValidate()
            var
                DateCalc: DateFormula;
            begin
                //DE55 START
                if Format("Actual Shipping Time") = '' then Evaluate(DateCalc, '<0D>')
                else
                    DateCalc:="Actual Shipping Time";
                if not(CopyStr(Format(DateCalc), 1, 1)in['+', '-'])then if Evaluate(DateCalc, '+' + Format(DateCalc))then;
                if "Vend Ackn Shipment Date" <> 0D then "Promised Receipt Date":=CalcDate(DateCalc, "Vend Ackn Shipment Date");
            end;
        }
        field(50007; "Adj. Ship Date"; Date)
        {
            Caption = 'Adj. Ship Date';
            Description = 'DE55';

            trigger OnValidate()
            begin
                Validate("Adj. Delivery Date"); //DE56
            end;
        }
        field(50008; "Adj. Delivery Date"; Date)
        {
            Description = 'DE56';
            Editable = false;

            trigger OnValidate()
            var
                DateCalc: DateFormula;
            begin
                //DE56 START
                if Format("Actual Shipping Time") = '' then begin
                    if Format(Rec."Lead Time Calculation") = '' then Evaluate(DateCalc, '<0D>')
                    else
                        DateCalc:=Rec."Lead Time Calculation";
                end
                else
                    DateCalc:="Actual Shipping Time";
                if not(CopyStr(Format(DateCalc), 1, 1)in['+', '-'])then if Evaluate(DateCalc, '+' + Format(DateCalc))then;
                if "Adj. Ship Date" <> 0D then "Adj. Delivery Date":=CalcDate(DateCalc, "Adj. Ship Date");
            //DE56 FINISH
            end;
        }
        /* DRS 10/4/2024 Don't think this was acutal mod
        modify("No.")
        {
            TableRelation = if (Type = const(" ")) "Standard Text"
            else
            if (Type = const("G/L Account"),
                                     "System-Created Entry" = const(false)) "G/L Account" where("Direct Posting" = const(true),
                                                                                               "Account Type" = const(Posting),
                                                                                               Blocked = const(false))
            else
            if (Type = const("G/L Account"), "System-Created Entry" = const(true)) "G/L Account"
            else
            if (Type = const("Fixed Asset")) "Fixed Asset"
            else
            if (Type = const("Charge (Item)")) "Item Charge"
            else
            if (Type = const(Item)) Item
            else
            if (Type = const(Resource)) Resource;
        } */
        modify("Lead Time Calculation")
        {
        Caption = 'Expected Shipping Time';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Cost Category","Job Task No.","Job No.","Document Type")
    // {
    // SumIndexFields = "Outstanding Amount","Amt. Rcd. Not Invoiced","Outstanding Amount (LCY)","Amt. Rcd. Not Invoiced (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Job No.","Job Task No.")
    // {
    // }
    }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Document Type","Job Contract Entry No.")
    // {
    // SumIndexFields = Quantity,"Quantity Invoiced","Outstanding Quantity","Quantity Received","Outstanding Qty. (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Document Type","Expected Receipt Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key6;"Document Type","Job No.",Type,"No.","Cost Category")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Document Type","Master Job No.","Job No.","Cost Category","Expected Receipt Date",Type,"Qty. Rcd. Not Invoiced")
    // {
    // SumIndexFields = "Outstanding Amount","Amt. Rcd. Not Invoiced","Outstanding Amount (LCY)","Amt. Rcd. Not Invoiced (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key8;"Document Type","Amt. Rcd. Not Invoiced (LCY)")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key9;"Cost Category","Job Task No.","Job No.","Master Job No.","Document Type")
    // {
    // SumIndexFields = "Outstanding Amount","Amt. Rcd. Not Invoiced";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key10;"Person Responsible","Job Project No.","Bill-to Customer No.","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code")
    // {
    // SumIndexFields = "Outstanding Amount","Amt. Rcd. Not Invoiced";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key11;"Document Type","Master Job No.","Job No.","Job Task No.","Cost Category","Expected Receipt Date","Qty. Rcd. Not Invoiced")
    // {
    // SumIndexFields = "Outstanding Amount","Amt. Rcd. Not Invoiced","Amt. Rcd. Not Invoiced (LCY)","Outstanding Amt w/o Vat","Amt. Rcd. Not Invoiced w/o Vat";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key12;"Cost Category","Master Job No.","Document Type")
    // {
    // SumIndexFields = "Outstanding Amount (LCY)","Amt. Rcd. Not Invoiced (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key13;"Document Type","Temp Budget Line No.")
    // {
    // SumIndexFields = "Outstanding Quantity";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key14;"Job No.","No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key15;"Buy-from Vendor No.","No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key16;"Document Type","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code","Expected Receipt Date")
    // {
    // SumIndexFields = Amount,"Outstanding Amount (LCY)";
    // }
    //BCUpgrade DRS - skipping date validations lot of work...leave out for now 
    //Unsupported feature: Code Modification on "GetUpdateBasicDates(PROCEDURE 43)".
    //procedure GetUpdateBasicDates();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetPurchHeader;
    IF PurchHeader."Expected Receipt Date" <> 0D THEN
      VALIDATE("Expected Receipt Date",PurchHeader."Expected Receipt Date")
    ELSE
      VALIDATE("Order Date",PurchHeader."Order Date");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //DE55
    //GetPurchHeader;
    //IF PurchHeader."Expected Receipt Date" <> 0D THEN
    //  VALIDATE("Expected Receipt Date",PurchHeader."Expected Receipt Date")
    //ELSE
    //  VALIDATE("Order Date",PurchHeader."Order Date");
    */
    //end;
    procedure ItemRefNoToComment()
    var
        PurchCommentLine: Record "Purch. Comment Line";
        PurchCommentLineT: Record "Purch. Comment Line";
        NextCommentLineNo: Integer;
    begin
        //DE
        if Rec."Item Reference No." <> '' then begin
            if(Rec."Item Reference No." <> xRec."Item Reference No.") and (xRec."Item Reference No." <> '')then begin
                PurchCommentLine.SetRange("Document Type", Rec."Document Type");
                PurchCommentLine.SetRange("No.", Rec."Document No.");
                PurchCommentLine.SetRange(Code, 'PN');
                PurchCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                PurchCommentLine.DeleteAll();
                PurchCommentLine.Reset();
                PurchCommentLine.SetRange("Document Type", Rec."Document Type");
                PurchCommentLine.SetRange("No.", Rec."Document No.");
                PurchCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                if PurchCommentLine.FindFirst()then NextCommentLineNo:=ROUND((PurchCommentLine."Line No." / 2), 1.0)
                else
                    NextCommentLineNo:=100;
                PurchCommentLineT.Init();
                PurchCommentLineT."Document Type":=Rec."Document Type";
                PurchCommentLineT."No.":=Rec."Document No.";
                PurchCommentLineT."Document Line No.":=Rec."Line No.";
                PurchCommentLineT."Line No.":=NextCommentLineNo;
                PurchCommentLineT.Date:=WorkDate();
                PurchCommentLineT.Code:='PN';
                PurchCommentLineT.Comment:='PN: ' + Rec."Item Reference No.";
                PurchCommentLineT.Insert();
                Rec."Vendor Item No.":='';
            end
            else
            begin
                PurchCommentLine.SetRange("Document Type", Rec."Document Type");
                PurchCommentLine.SetRange("No.", Rec."Document No.");
                PurchCommentLine.SetRange(Code, 'PN');
                PurchCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                PurchCommentLine.DeleteAll();
                PurchCommentLine.Reset();
                PurchCommentLine.SetRange("Document Type", Rec."Document Type");
                PurchCommentLine.SetRange("No.", Rec."Document No.");
                PurchCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                if PurchCommentLine.FindFirst()then NextCommentLineNo:=ROUND((PurchCommentLine."Line No." / 2), 1.0)
                else
                    NextCommentLineNo:=100;
                PurchCommentLineT.Init();
                PurchCommentLineT."Document Type":=Rec."Document Type";
                PurchCommentLineT."No.":=Rec."Document No.";
                PurchCommentLineT."Document Line No.":=Rec."Line No.";
                PurchCommentLineT."Line No.":=NextCommentLineNo;
                PurchCommentLineT.Date:=WorkDate();
                PurchCommentLineT.Code:='PN';
                PurchCommentLineT.Comment:='PN: ' + Rec."Item Reference No.";
                PurchCommentLineT.Insert();
                Rec."Vendor Item No.":='';
            end;
        end
        else
        begin
            PurchCommentLine.SetRange("Document Type", Rec."Document Type");
            PurchCommentLine.SetRange("No.", Rec."Document No.");
            PurchCommentLine.SetRange(Code, 'PN');
            PurchCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
            PurchCommentLine.DeleteAll();
        end;
    //DE
    end;
    var
}
