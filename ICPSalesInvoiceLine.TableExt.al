TableExtension 50129 ICPSalesInvoiceLine extends "Sales Invoice Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Deletion (Editable) on ""Posting Group"(Field 8)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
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
                if "Salesperson 1 Code" <> xRec."Salesperson 1 Code" then if UserSetupT.Get(UserId)then if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000)
                        else
                            Error(DEText000);
                if(xRec."Salesperson 1 Code" <> Rec."Salesperson 1 Code") and (Rec."Salesperson 1 Code" <> '')then if Salesperson.Get("Salesperson 1 Code")then Rec."Salesperson 1 Comm.":=Salesperson."Commission %";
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
                //DE3 begin
                if Rec."Salesperson 2 Code" <> xRec."Salesperson 2 Code" then if not UserSetupT.Get(UserId)then Error(DEText000)
                    else if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                if(xRec."Salesperson 2 Code" <> Rec."Salesperson 2 Code") and (Rec."Salesperson 2 Code" <> '')then if Salesperson.Get("Salesperson 2 Code")then Rec."Salesperson 2 Comm.":=Salesperson."Commission %";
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
                if Rec."Salesperson 1 Comm." <> xRec."Salesperson 1 Comm." then if NOT UserSetupT.Get(UserId)then Error(DEText000)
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
                if Rec."Salesperson 2 Comm." <> xRec."Salesperson 2 Comm." then if not UserSetupT.Get(UserId)then Error(DEText000)
                    else if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
            //DE3 end
            end;
        }
        /*  //V26.1 breaking change
        field(50024; "Sell-to Customer Name"; Text[50])
        {
            CalcFormula = lookup(Customer.Name where("No." = field("Sell-to Customer No.")));
            Description = 'DE10.1';
            FieldClass = FlowField;
        }
        */
        field(50026; "Print Comment on Invoice"; Boolean)
        {
            Description = 'DE17';

            trigger OnValidate()
            begin
                //DE17 START
                if Rec."Print Comment on Invoice" then if Rec."No." <> '' then Error(DE17Text001);
            //DE17 FINISH
            end;
        }
        field(50035; "Requested Shipment Date"; Date)
        {
            Description = 'DE34';
            Editable = true;
        }
        field(50080; "Planned Shipment Date"; Date)
        {
            Caption = 'Planned Shipment Date';
            Description = 'DE35';
        }
        field(50081; "Promised Shipment Date"; Date)
        {
            Caption = 'Promised Shipment Date';
            Description = 'DE35';
        }
        field(50122; "Order Date"; Date)
        {
            Description = 'DE18';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key2;Type,"No.")
    // {
    // SumIndexFields = Quantity,Amount;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Sell-to Customer No.",Type,"No.","Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Posting Date","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code")
    // {
    // SumIndexFields = Amount;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Document No.","Gen. Prod. Posting Group","Posting Group")
    // {
    // SumIndexFields = Amount,"Inv. Discount Amount","Line Discount Amount";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key8;"Posting Group","Gen. Prod. Posting Group","Posting Date")
    // {
    // SumIndexFields = Amount,"Inv. Discount Amount","Line Discount Amount";
    // }
    }
    var UserSetupT: Record "User Setup";
    DEText000: label 'You do not have permission to change this field.';
    DE17Text001: label 'Error - This field should only be checked for comment lines';
}
