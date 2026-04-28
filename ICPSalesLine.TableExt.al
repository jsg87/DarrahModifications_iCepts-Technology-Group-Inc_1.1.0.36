TableExtension 50112 ICPSalesLine extends "Sales Line"
{
    fields
    {
        //Unsupported feature: Property Deletion (Editable) on ""Inv. Discount Amount"(Field 69)".
        //Unsupported feature: Property Deletion (Editable) on ""Job Task No."(Field 1001)".
        //Unsupported feature: Property Deletion (Editable) on ""Job Contract Entry No."(Field 1002)".
        //iCepts 12.16.24 Add field DE QtyPicked for report 50019 RFM10403
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; "Lead Time"; Text[20])
        {
            Description = 'DE6.6';
        }
        field(50003; "Router Type"; Option)
        {
            Description = 'DE';
            Editable = false;
            OptionCaption = ' ,Assembly,Manufacturing';
            OptionMembers = " ", Assembly, Manufacturing;
        }
        field(50004; "Unit Price Warn. Date"; Date)
        {
            Description = 'DE23';
        }
        field(50005; "Unit Price Warn. User ID"; Code[50])
        {
            Description = 'DE23';
        }
        field(50020; "Salesperson 1 Code"; Code[10])
        {
            Description = 'DE3';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
                //DE3 begin
                if Rec."Salesperson 1 Code" <> xRec."Salesperson 1 Code" then if not UserSetupT.Get(UserId)then Error(DEText000)
                    else if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                if(xRec."Salesperson 1 Code" <> Rec."Salesperson 1 Code") and (Rec."Salesperson 1 Code" <> '')then if Salesperson.Get(Rec."Salesperson 1 Code")then Rec."Salesperson 1 Comm.":=Salesperson."Commission %";
                if Rec."Salesperson 1 Code" = '' then Rec."Salesperson 1 Comm.":=0;
            //DE3 end
            end;
        }
        field(50021; "Salesperson 2 Code"; Code[10])
        {
            Description = 'DE3';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
                //DE3
                if "Salesperson 2 Code" <> xRec."Salesperson 2 Code" then if not UserSetupT.Get(UserId)then Error(DEText000)
                    else if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                if(xRec."Salesperson 2 Code" <> Rec."Salesperson 2 Code") and (Rec."Salesperson 2 Code" <> '')then if Salesperson.Get(Rec."Salesperson 2 Code")then Rec."Salesperson 2 Comm.":=Salesperson."Commission %";
                if Rec."Salesperson 2 Code" = '' then Rec."Salesperson 2 Comm.":=0;
            //DE3 end
            end;
        }
        field(50022; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE3';

            trigger OnValidate()
            begin
                //DE3 begin
                if "Salesperson 1 Comm." <> xRec."Salesperson 1 Comm." then if not UserSetupT.Get(UserId)then Error(DEText000)
                    else if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
            //DE3 end
            end;
        }
        field(50023; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE3';

            trigger OnValidate()
            begin
                //DE3 begin
                if "Salesperson 2 Comm." <> xRec."Salesperson 2 Comm." then if not UserSetupT.Get(UserId)then Error(DEText000)
                    else if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
            end;
        //DE3 end
        }
        field(50025; "Customer Name"; Text[100])
        {
            CalcFormula = lookup("Sales Header"."Sell-to Customer Name" where("Document Type"=field("Document Type"), "No."=field("Document No.")));
            Description = 'DE6';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50026; "Print Comment on Invoice"; Boolean)
        {
            Description = 'DE17';

            trigger OnValidate()
            begin
                //DE17 START
                if "Print Comment on Invoice" then if "No." <> '' then Error(DE17Text001);
            //DE17 FINISH
            end;
        }
        field(50030; "Ready for Picking"; Boolean)
        {
            CalcFormula = lookup("Sales Header"."Ready for Picking" where("Document Type"=field("Document Type"), "No."=field("Document No.")));
            Description = 'DE5,Flowfield';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50031; "Shipping Advice"; Option)
        {
            Caption = 'Shipping Advice';
            Description = 'DE6.1';
            Editable = false;
            OptionCaption = 'Partial,Complete';
            OptionMembers = Partial, Complete;
        }
        field(50033; "Return Action"; Code[10])
        {
            Caption = 'Action';
            Description = 'DE11';
            TableRelation = "Return Attributes".Code where("Item Attribute"=const(Action));
        }
        field(50034; "Return/Restock"; Code[10])
        {
            Description = 'DE11';
            TableRelation = "Return Attributes".Code where("Item Attribute"=const("Return/Restock"));
        }
        field(50035; "Requested Shipment Date"; Date)
        {
            Description = 'DE34';
            Editable = false;

            trigger OnValidate()
            begin
                //DE34 START
                if(Format("Shipping Time") <> '') and ("Requested Delivery Date" <> 0D)then begin
                    if Evaluate(ShipTime, ('-' + Format("Shipping Time")))then "Requested Shipment Date":=CalcDate(ShipTime, "Requested Delivery Date"); // -1;
                end
                else
                    "Requested Shipment Date":="Requested Delivery Date";
            /* BCUpdate DRS Function was part of cost control
                if "Requested Shipment Date" <> 0D then
                    "Requested Shipment Date" := DateEval.FindNextBusinessDay("Requested Delivery Date", ("Requested Delivery Date" -
                                "Requested Shipment Date"), -1, ''); */
            //DE34 FINISH
            end;
        }
        field(50036; BOM; Boolean)
        {
        /* BCUpdate DRS
              CalcFormula = exist("Item Planning Line" where("Parent Item No." = field("No.")));
              Description = 'DE';
              Editable = false;
              FieldClass = FlowField; */
        }
        field(50120; "Order Status"; Option)
        {
            CalcFormula = lookup("Sales Header".Status where("Document Type"=field("Document Type"), "No."=field("Document No.")));
            Caption = 'Status';
            Description = 'DE5,Flowfield';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment';
            OptionMembers = Open, Released, "Pending Approval", "Pending Prepayment";
        }
        field(50121; "Inv. Discount %"; Decimal)
        {
            Description = 'DE6';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                //DE6 begin
                TestStatusOpen;
                "Inv. Discount Amount":=ROUND(ROUND(Quantity * "Unit Price", 0.01) * "Inv. Discount %" / 100, 0.01);
                "Line Discount Amount":=0;
                "Line Discount %":=0;
                CalcInvDiscToInvoice();
                UpdateAmounts();
            //DE6 end
            end;
        }
        field(50122; "Order Date"; Date)
        {
            Description = 'DE18';
        }
        field(50123; "DE Promised Shipment Date"; Date)
        {
            Description = 'DE18';
        }
        field(50124; "DE Planned Shipment Date"; Date)
        {
            Description = 'DE18';
        }
        field(50150; "DE QtyPicked"; Decimal)
        {
            Description = 'For report SOasPickPack'; //rfm10403 12.16.24
        }
        modify("Promised Delivery Date")
        {
        Caption = 'Promised Shipment Date';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // 
    // //Unsupported feature: Property Modification (SumIndexFields) on ""Document Type",Type,"No.","Variant Code","Drop Shipment","Location Code","Shipment Date"(Key)".
    // 
    // key(Key1;"Document Type","Shipment Date","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code")
    // {
    // SumIndexFields = Amount,"Outstanding Amount (LCY)","Shipped Not Invoiced (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Document Type","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code","Shipment Date")
    // {
    // SumIndexFields = Amount,"Outstanding Amount (LCY)","Shipped Not Invoiced (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Shipment Date","Document No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Document Type","Planned Shipment Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Document Type","Master Job No.","Job No.","Shipment Date")
    // {
    // SumIndexFields = "Outstanding Amount (LCY)","Shipped Not Invoiced (LCY)","Outstanding Amount","Shipped Not Invoiced","Line Amount","Outstanding Amt w/o Vat","Shipped Not Invoiced w/o Vat";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key6;"Master Job No.","Job No.","Shipment Date","No.","Bill-to Customer No.","Person Responsible","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Document Type","Document No.","Job No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key8;"No.","Location Code","Shipment Date")
    // {
    // MaintainSQLIndex = false;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key9;"No.","Location Code","Requested Delivery Date")
    // {
    // MaintainSQLIndex = false;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key10;"Document Type",Type,"No.")
    // {
    // SumIndexFields = "Quantity (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key11;"Document Type","Salesperson 1 Code","Salesperson 2 Code","Order Date")
    // {
    // SumIndexFields = "Shipped Not Invoiced","Outstanding Amount";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key12;"Requested Delivery Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key13;"No.","Location Code","Requested Shipment Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key14;"No.","Location Code","Order Date")
    // {
    // }
    }
    //DE start
    procedure ItemReferNoToComment()
    var
        SalesCommentLine: Record "Sales Comment Line";
        SalesCommentLineT: Record "Sales Comment Line";
        NextCommentLineNo: Integer;
    begin
        if Rec."Item Reference No." <> '' then begin
            if(Rec."Item Reference No." <> xRec."Item Reference No.") and (xRec."Item Reference No." <> '')then begin
                SalesCommentLine.SetRange("Document Type", Rec."Document Type");
                SalesCommentLine.SetRange("No.", Rec."Document No.");
                SalesCommentLine.SetRange(Code, 'PN');
                SalesCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                SalesCommentLine.DeleteAll();
                SalesCommentLine.Reset();
                SalesCommentLine.SetRange("Document Type", Rec."Document Type");
                SalesCommentLine.SetRange("No.", Rec."Document No.");
                SalesCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                if SalesCommentLine.FindFirst()then NextCommentLineNo:=ROUND((SalesCommentLine."Line No." / 2), 1.0)
                else
                    NextCommentLineNo:=100;
                SalesCommentLineT.Init();
                SalesCommentLineT."Document Type":=Rec."Document Type";
                SalesCommentLineT."No.":=Rec."Document No.";
                SalesCommentLineT."Document Line No.":=Rec."Line No.";
                SalesCommentLineT."Line No.":=NextCommentLineNo;
                SalesCommentLineT.Date:=WorkDate();
                SalesCommentLineT.Code:='PN';
                SalesCommentLineT.Comment:='PN: ' + Rec."Item Reference No.";
                SalesCommentLineT."Print On Quote":=true;
                SalesCommentLineT."Print On Pick Ticket":=true;
                SalesCommentLineT."Print On Order Confirmation":=true;
                SalesCommentLineT."Print On Shipment":=true;
                SalesCommentLineT."Print On Invoice":=true;
                SalesCommentLineT."Print On Credit Memo":=true;
                SalesCommentLineT."Print On Return Authorization":=true;
                SalesCommentLineT."Print On Return Receipt":=true;
                SalesCommentLineT.Insert();
            end
            else
            begin
                SalesCommentLine.SetRange("Document Type", Rec."Document Type");
                SalesCommentLine.SetRange("No.", Rec."Document No.");
                SalesCommentLine.SetRange(Code, 'PN');
                SalesCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                SalesCommentLine.DeleteAll();
                SalesCommentLine.Reset();
                SalesCommentLine.SetRange("Document Type", Rec."Document Type");
                SalesCommentLine.SetRange("No.", Rec."Document No.");
                SalesCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
                if SalesCommentLine.FindFirst()then NextCommentLineNo:=ROUND((SalesCommentLine."Line No." / 2), 1.0)
                else
                    NextCommentLineNo:=100;
                SalesCommentLineT.Init();
                SalesCommentLineT."Document Type":=Rec."Document Type";
                SalesCommentLineT."No.":=Rec."Document No.";
                SalesCommentLineT."Document Line No.":=Rec."Line No.";
                SalesCommentLineT."Line No.":=NextCommentLineNo;
                SalesCommentLineT.Date:=WorkDate();
                SalesCommentLineT.Code:='PN';
                SalesCommentLineT.Comment:='PN: ' + Rec."Item Reference No.";
                SalesCommentLineT."Print On Quote":=true;
                SalesCommentLineT."Print On Pick Ticket":=true;
                SalesCommentLineT."Print On Order Confirmation":=true;
                SalesCommentLineT."Print On Shipment":=true;
                SalesCommentLineT."Print On Invoice":=true;
                SalesCommentLineT."Print On Credit Memo":=true;
                SalesCommentLineT."Print On Return Authorization":=true;
                SalesCommentLineT."Print On Return Receipt":=true;
                SalesCommentLineT.Insert();
            end;
        end
        else
        begin
            SalesCommentLine.SetRange("Document Type", Rec."Document Type");
            SalesCommentLine.SetRange("No.", Rec."Document No.");
            SalesCommentLine.SetRange(Code, 'PN');
            SalesCommentLine.SetFilter("Document Line No.", '%1', Rec."Line No.");
            SalesCommentLine.DeleteAll();
        end;
    end; //DE end
    var "--DE23--": Integer;
    CompPrice: Decimal;
    "--DE34--": Integer;
    ShipTime: DateFormula;
    ReqShipDate: Date;
    UserSetupT: Record "User Setup";
    DEText000: label 'You do not have permission to edit this field.';
    DE17Text001: label 'Error - This field should only be checked for comment lines';
    DE23Text001: label 'Warning - The Cost of this Item is %1.  The price should be a minimum of %2.';
}
