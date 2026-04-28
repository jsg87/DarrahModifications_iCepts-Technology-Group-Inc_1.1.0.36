Table 50012 "Product - Services"
{
    DrillDownPageID = "Product - Services";
    LookupPageID = "Product - Services";

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(5; Description; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
