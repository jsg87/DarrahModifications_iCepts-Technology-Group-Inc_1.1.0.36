TableExtension 50130 ICPSalesCrMemoHeader extends "Sales Cr.Memo Header"
{
    fields
    {
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "User Id on Make Order"; Code[40])
        {
            Editable = false;
        }
        field(50003; "Cust. Shipping Acct. No."; Code[30])
        {
            Description = 'DE';
        }
        field(50010; "Web Site Order"; Boolean)
        {
        }
        field(50020; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE3';
        }
        field(50029; "Inv. Posting Grp Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Inventory Posting Group".Code;
        }
        field(50030; "Gen. Prod. Code Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Gen. Product Posting Group";
        }
        field(50031; "Amount by Gen. Prod"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Sales Cr.Memo Line".Amount where("Document No."=field("No."), "Gen. Prod. Posting Group"=field("Gen. Prod. Code Filter"), "Posting Group"=field("Inv. Posting Grp Filter")));
            Caption = 'Amount by Gen. Prod';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50032; "Inv.Disc.Amt by Gen. Prod"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Sales Cr.Memo Line"."Inv. Discount Amount" where("Document No."=field("No."), "Gen. Prod. Posting Group"=field("Gen. Prod. Code Filter"), "Posting Group"=field("Inv. Posting Grp Filter")));
            Caption = 'Amount by Gen. Prod';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50033; "LineDisc.Amt by Gen. Prod"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Sales Cr.Memo Line"."Line Discount Amount" where("Document No."=field("No."), "Gen. Prod. Posting Group"=field("Gen. Prod. Code Filter"), "Posting Group"=field("Inv. Posting Grp Filter")));
            Caption = 'Amount by Gen. Prod';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50036; "Orig. Ship-to Code"; Code[10])
        {
            Description = 'DE35';
            TableRelation = "Ship-to Address".Code where("Customer No."=field("Sell-to Customer No."));
        }
        field(50037; "Orig. Ship-to Name"; Text[50])
        {
            Description = 'DE35';
        }
        field(50038; "Orig. Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
            Description = 'DE35';
        }
        field(50039; "Orig. Ship-to Address"; Text[50])
        {
            Caption = 'Ship-to Address';
            Description = 'DE35';
        }
        field(50040; "Orig. Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            Description = 'DE35';
        }
        field(50041; "Orig. Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            Description = 'DE35';
        }
        field(50042; "Orig. Ship-to Contact"; Text[50])
        {
            Caption = 'Ship-to Contact';
            Description = 'DE35';
        }
        field(50043; "Orig. Ship-to Post Code"; Code[20])
        {
            Caption = 'Ship-to ZIP Code';
            Description = 'DE35';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50044; "Orig. Ship-to County"; Text[30])
        {
            Caption = 'Ship-to State';
            Description = 'DE35';
        }
        field(50045; "Orig. Ship-to Country Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            Description = 'DE35';
            TableRelation = "Country/Region";
        }
        modify("External Document No.")
        {
        Caption = 'Customer PO';
        }
        modify("Your Reference")
        {
        Caption = 'Su/Ntra. ref.';
        //Unsupported feature: Property Insertion (Description) on ""Your Reference"(Field 11)".
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Salesperson Code")
    // {
    // }
    }
}
