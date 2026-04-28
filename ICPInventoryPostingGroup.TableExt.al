TableExtension 50123 ICPInventoryPostingGroup extends "Inventory Posting Group"
{
    fields
    {
        field(50000; "Gen.Prod. Posting Group Filter"; Code[10])
        {
            Description = 'DE38';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(50001; "Date Filter"; Date)
        {
            Description = 'DE38';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(50002; "COGS (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -sum("Value Entry"."Cost Amount (Actual)" where("Item Ledger Entry Type"=const(Sale), "Posting Date"=field("Date Filter"), "Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Inventory Posting Group"=field(Code)));
            Caption = 'COGS ($)';
            Description = 'DE38';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "Sales (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Value Entry"."Sales Amount (Actual)" where("Item Ledger Entry Type"=const(Sale), "Posting Date"=field("Date Filter"), "Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Inventory Posting Group"=field(Code)));
            Caption = 'Sales ($)';
            Description = 'DE38';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Expected COGS (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = -sum("Value Entry"."Cost Amount (Expected)" where("Item Ledger Entry Type"=const(Sale), "Posting Date"=field("Date Filter"), "Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Inventory Posting Group"=field(Code)));
            Caption = 'Expected COGS ($)';
            Description = 'DE38';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "Invoice Amount"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line".Amount where("Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Posting Group"=field(Code), "Posting Date"=field("Date Filter")));
            Description = 'DE38.1';
            FieldClass = FlowField;
        }
        field(50007; "Inv Disc Amount"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line"."Inv. Discount Amount" where("Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Posting Group"=field(Code), "Posting Date"=field("Date Filter")));
            Description = 'DE38.1';
            FieldClass = FlowField;
        }
        field(50008; "Inv Line Disc Amount"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line"."Line Discount Amount" where("Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Posting Group"=field(Code), "Posting Date"=field("Date Filter")));
            Description = 'DE38.1';
            FieldClass = FlowField;
        }
        field(50009; "Credit Memo Amount"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line".Amount where("Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Posting Group"=field(Code), "Posting Date"=field("Date Filter")));
            Description = 'DE38.1';
            FieldClass = FlowField;
        }
        field(50010; "CM Disc Amount"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line"."Inv. Discount Amount" where("Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Posting Group"=field(Code), "Posting Date"=field("Date Filter")));
            Description = 'DE38.1';
            FieldClass = FlowField;
        }
        field(50011; "CM Line Disc Amount"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line"."Line Discount Amount" where("Gen. Prod. Posting Group"=field("Gen.Prod. Posting Group Filter"), "Posting Group"=field(Code), "Posting Date"=field("Date Filter")));
            Description = 'DE38.1';
            FieldClass = FlowField;
        }
    }
}
