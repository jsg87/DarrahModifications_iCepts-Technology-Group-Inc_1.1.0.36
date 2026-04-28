TableExtension 50102 ICPSalespersonPurchaser extends "Salesperson/Purchaser"
{
    fields
    {
        field(50000; "Salesperson Type"; Option)
        {
            OptionCaption = 'Internal,External';
            OptionMembers = Internal, External;
        }
        field(50001; "Base Sales Amount"; Decimal)
        {
            Description = 'DE6.9';
        }
        field(50002; "Base Profit Amount"; Decimal)
        {
            Description = 'DE6.9';
        }
        field(50003; "Base Margin %"; Decimal)
        {
            Description = 'DE6.9';
        }
        field(50004; "Shipped Not Invoiced 1"; Decimal)
        {
            CalcFormula = sum("Sales Line"."Shipped Not Invoiced" where("Document Type"=const(Order), "Order Date"=field("Date Filter"), "Salesperson 1 Code"=field(Code)));
            Description = 'DE18';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "Shipped Not Invoiced 2"; Decimal)
        {
            CalcFormula = sum("Sales Line"."Shipped Not Invoiced" where("Document Type"=const(Order), "Order Date"=field("Date Filter"), "Salesperson 2 Code"=field(Code)));
            Description = 'DE18';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "Outstanding Amount 1"; Decimal)
        {
            CalcFormula = sum("Sales Line"."Outstanding Amount" where("Document Type"=const(Order), "Order Date"=field("Date Filter"), "Salesperson 1 Code"=field(Code)));
            Description = 'DE18';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "Outstanding Amount 2"; Decimal)
        {
            CalcFormula = sum("Sales Line"."Outstanding Amount" where("Document Type"=const(Order), "Order Date"=field("Date Filter"), "Salesperson 2 Code"=field(Code)));
            Description = 'DE18';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50008; "Sales Invoice Line Amount 1"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line"."Line Amount" where("Order Date"=field("Date Filter"), "Salesperson 1 Code"=field(Code)));
            Description = 'DE18';
            Editable = true;
            FieldClass = FlowField;
        }
        field(50009; "Sales Invoice Line Amount 2"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line"."Line Amount" where("Order Date"=field("Date Filter"), "Salesperson 2 Code"=field(Code)));
            Description = 'DE18';
            Editable = true;
            FieldClass = FlowField;
        }
        field(50010; "Sales Cr.Memo Line Amt. 1"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line"."Line Amount" where("Posting Date"=field("Date Filter"), "Salesperson 1 Code"=field(Code)));
            Description = 'DE18';
            Editable = true;
            FieldClass = FlowField;
        }
        field(50011; "Sales Cr.Memo Line Amt. 2"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line"."Line Amount" where("Posting Date"=field("Date Filter"), "Salesperson 2 Code"=field(Code)));
            Description = 'DE18';
            Editable = true;
            FieldClass = FlowField;
        }
        field(50020; "On Snapshot"; Boolean)
        {
            Description = 'DE18';
        }
    }
}
