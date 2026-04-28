TableExtension 50128 ICPSalesInvoiceHeader extends "Sales Invoice Header"
{
    fields
    {
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "User Id on Make Order"; Code[50])
        {
            Editable = false;
        }
        field(50002; "Salesperson 2"; Code[20])
        {
            Description = 'DE';
            TableRelation = "Salesperson/Purchaser".Code;

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
                //DE3
                if(xRec."Salesperson 2" <> "Salesperson 2") and ("Salesperson 2" <> '')then if Salesperson.Get("Salesperson 2")then "Salesperson 2 Comm.":=Salesperson."Commission %";
                if "Salesperson 2" = '' then "Salesperson 2 Comm.":=0;
                Message(DEText002, '2');
            end;
        }
        field(50003; "Cust. Shipping Acct. No."; Code[30])
        {
            Description = 'DE4';
        }
        field(50009; "Reason Late"; Option)
        {
            Description = 'DE40';
            OptionMembers = " ", A, B, C;
        }
        field(50010; "Web Site Order"; Boolean)
        {
        }
        field(50011; ITAR; Boolean)
        {
            Description = 'DE79';
        }
        field(50020; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE3';
        }
        field(50021; "Salesperson 2 Comm."; Decimal)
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
            CalcFormula = sum("Sales Invoice Line".Amount where("Document No."=field("No."), "Gen. Prod. Posting Group"=field("Gen. Prod. Code Filter"), "Posting Group"=field("Inv. Posting Grp Filter")));
            Caption = 'Amount by Gen. Prod';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50032; "Inv. Disc.Amt by Gen. Prod"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Sales Invoice Line"."Inv. Discount Amount" where("Document No."=field("No."), "Gen. Prod. Posting Group"=field("Gen. Prod. Code Filter"), "Posting Group"=field("Inv. Posting Grp Filter")));
            Caption = 'Inv. Disc.Amt by Gen. Prod';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50033; "Line Disc.Amt by Gen. Prod"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Sales Invoice Line"."Line Discount Amount" where("Document No."=field("No."), "Gen. Prod. Posting Group"=field("Gen. Prod. Code Filter"), "Posting Group"=field("Inv. Posting Grp Filter")));
            Caption = 'Line Disc.Amt by Gen. Prod';
            Editable = false;
            FieldClass = FlowField;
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
    // key(Key1;"Order Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Sell-to Customer Name")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Salesperson Code")
    // {
    // }
    }
    var DEText002: label 'Salesperson %1 has been change in the header but not the lines. \You will need to manually change the lines.';
}
