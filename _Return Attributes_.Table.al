Table 50005 "Return Attributes"
{
    LookupPageID = "Sales Return Attributes";

    fields
    {
        field(1; "Item Attribute"; Option)
        {
            OptionCaption = 'Action,Return/Restock,Disposition';
            OptionMembers = "Action", "Return/Restock", Disposition;
        }
        field(2; "Code"; Code[10])
        {
        }
        field(3; Description; Text[50])
        {
        }
    }
    keys
    {
        key(Key1; "Item Attribute", "Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
