Table 50016 "Purchase Return Buffer"
{
    DrillDownPageID = "Customer Shipping Label";

    fields
    {
        field(1; "Document Return No."; Code[20])
        {
        }
        field(2; "Return Status"; Text[30])
        {
            Description = 'Entered,Partially Posted,Posted';
        }
        field(3; "Occurance No."; Integer)
        {
        }
        field(4; "Document Date"; Date)
        {
        }
        field(5; "Account No."; Code[20])
        {
            TableRelation = if("Transaction Type"=const(Purchase))Vendor."No."
            else if("Transaction Type"=const(Sale))Customer."No.";
        }
        field(6; "Account Name"; Text[50])
        {
        }
        field(7; "Item No."; Code[20])
        {
            TableRelation = Item;
        }
        field(8; "Qty to Return"; Decimal)
        {
        }
        field(9; "Qty. Returned Not Credited"; Decimal)
        {
        }
        field(10; "Line No."; Integer)
        {
        }
        field(11; "Transaction Type"; Option)
        {
            Description = 'Purchase,Sale';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase, Sale;
        }
        field(20; "Unit Cost"; Decimal)
        {
        }
        field(21; "Amt. To Return"; Decimal)
        {
        }
        field(22; "Amt. Returned Not Credited"; Decimal)
        {
        }
        field(23; "Amt. Credited"; Decimal)
        {
        }
        field(30; "Return Code"; Code[10])
        {
            TableRelation = "Return Reason".Code;
        }
        field(31; "Qty. Credited"; Decimal)
        {
        }
        field(50000; "Archive Return Order Date"; Date)
        {
            CalcFormula = lookup("Sales Header Archive"."Order Date" where("No."=field("Document Return No.")));
            Description = 'DE76';
            FieldClass = FlowField;
        }
        field(50001; "Archive Return Post Date"; Date)
        {
            CalcFormula = lookup("Sales Header Archive"."Posting Date" where("No."=field("Document Return No.")));
            Description = 'DE76';
            FieldClass = FlowField;
        }
        field(50002; "Return Order Date"; Date)
        {
            CalcFormula = lookup("Sales Header"."Order Date" where("No."=field("Document Return No.")));
            Description = 'DE76';
            FieldClass = FlowField;
        }
        field(50003; "Return Order Post Date"; Date)
        {
            CalcFormula = lookup("Sales Header"."Posting Date" where("No."=field("Document Return No.")));
            Description = 'DE76';
            FieldClass = FlowField;
        }
        field(50004; "Archive Purch Ret. Order Date"; Date)
        {
            CalcFormula = lookup("Purchase Header Archive"."Order Date" where("No."=field("Document Return No.")));
            Description = 'DE75';
            FieldClass = FlowField;
        }
        field(50005; "Archive Purch Ret. Post Date"; Date)
        {
            CalcFormula = lookup("Purchase Header Archive"."Posting Date" where("No."=field("Document Return No.")));
            Description = 'DE75';
            FieldClass = FlowField;
        }
        field(50006; "Purch Ret. Order Date"; Date)
        {
            CalcFormula = lookup("Purchase Header"."Order Date" where("No."=field("Document Return No.")));
            Description = 'DE75';
            FieldClass = FlowField;
        }
        field(50007; "Purch Ret. Order Post Date"; Date)
        {
            CalcFormula = lookup("Purchase Header"."Posting Date" where("No."=field("Document Return No.")));
            Description = 'DE75';
            FieldClass = FlowField;
        }
    }
    keys
    {
        key(Key1; "Document Return No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Account No.")
        {
        }
        key(Key3; "Return Code", "Transaction Type", "Document Date")
        {
            SumIndexFields = "Amt. Credited", "Qty. Credited";
        }
    }
    fieldgroups
    {
    }
}
