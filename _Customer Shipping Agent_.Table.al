Table 50001 "Customer Shipping Agent"
{
    fields
    {
        field(1; "Customer No."; Code[20])
        {
            Editable = false;
            TableRelation = Customer;
        }
        field(2; "Ship-to Code"; Code[10])
        {
            Editable = false;
        }
        field(3; "Shipping Agent"; Code[10])
        {
            TableRelation = "Shipping Agent";
        }
        field(4; "Account No."; Code[30])
        {
        }
    }
    keys
    {
        key(Key1; "Customer No.", "Ship-to Code", "Shipping Agent")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
    trigger OnInsert()
    begin
        if GetFilter("Customer No.") <> '' then if GetRangeMin("Customer No.") = GetRangemax("Customer No.")then Validate("Customer No.", GetRangeMin("Customer No."));
        if GetFilter("Ship-to Code") <> '' then if GetRangeMin("Ship-to Code") = GetRangemax("Ship-to Code")then Validate("Ship-to Code", GetRangeMin("Ship-to Code"));
    end;
}
