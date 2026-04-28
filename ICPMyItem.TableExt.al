TableExtension 50205 ICPMyItem extends "My Item"
{
    fields
    {
        field(50000; "Req. Category"; Text[10])
        {
            Caption = 'Requisition Category';
            Editable = false;
        }
        field(50002; "Item Lead Time"; DateFormula)
        {
            Caption = 'Lead Time Calculation';
        }
        field(50003; "Last Direct Cost"; Decimal)
        {
            Caption = 'Last Direct Cost';
        }
        field(50004; "Reorder Point"; Decimal)
        {
            Caption = 'Reorder Point';
        }
        field(50005; "Reorder Quantity"; Decimal)
        {
            Caption = 'Reorder Quantity';
            DataClassification = ToBeClassified;
        }
        field(50006; QtyOnJobs; Decimal)
        {
            Caption = 'Qty. on Jobs';
            DataClassification = ToBeClassified;
        }
        field(50007; QtyOnPOs; Decimal)
        {
            Caption = 'Qty. on POs';
            DataClassification = ToBeClassified;
        }
        field(50008; QtyOnSOs; Decimal)
        {
            Caption = 'Qty. on SOs';
            DataClassification = ToBeClassified;
        }
        field(50009; QtyOnPlan; Decimal)
        {
            Caption = 'Qty. on Plan';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"User ID","Req. Category","Item No.")
    // {
    // }
    }
}
