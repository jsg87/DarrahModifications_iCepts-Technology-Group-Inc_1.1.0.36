Table 50013 "Job Serial Nos."
{
    DrillDownPageID = "Job Serial Nos. List";
    LookupPageID = "Job Serial Nos. List";

    fields
    {
        field(10; "Job No."; Code[20])
        {
        }
        field(15; "Serial No."; Code[20])
        {
        }
        field(20; "Item No."; Code[20])
        {
        }
        field(25; Description; Text[50])
        {
        }
        field(30; "Serial No. Allocated"; Boolean)
        {
        }
        field(35; Posted; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Job No.", "Serial No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
