Table 50004 "OH Tax Detail"
{
    fields
    {
        field(10; "No."; Code[20])
        {
        }
        field(20; "Posting Date"; Date)
        {
        }
        field(30; "Bill-to Customer No."; Code[20])
        {
        }
        field(40; "Bill-to Name"; Text[50])
        {
        }
        field(50; "Ship-to State"; Text[30])
        {
        }
        field(60; Taxable; Integer)
        {
            Description = '1 is yes, 2 is no';
        }
        field(70; "Tax Area Code"; Code[20])
        {
        }
        field(80; Amount; Decimal)
        {
        }
        field(90; "Sales Tax"; Decimal)
        {
        }
        field(100; "Amount Including Tax"; Decimal)
        {
        }
        field(110; "State of OH"; Integer)
        {
            Description = '1 is yes, 2 is no';
        }
        field(120; "Invoice-CrMemo"; Integer)
        {
            Description = '1 is Inv, 2 is CrMemo';
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "State of OH", Taxable, "Invoice-CrMemo")
        {
        }
        key(Key3; "State of OH", Taxable, "Tax Area Code", "Invoice-CrMemo")
        {
        }
    }
    fieldgroups
    {
    }
}
