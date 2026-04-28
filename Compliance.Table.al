Table 50019 Compliance
{
    fields
    {
        field(1; Type; Option)
        {
            OptionCaption = ' ,Examples,Conflict Minerals, RoHS 2015/863,RoHS,REACH,REACH EC 1907/2006,CA Prop 65,1st Article';
            OptionMembers = " ", Examples, "Conflict Minerals", " RoHS 2015/863", RoHS, REACH, "REACH EC 1907/2006", "CA Prop 65", "1st Article";
        }
        field(2; "Item No."; Code[20])
        {
            TableRelation = Item;
        }
        field(3; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
        }
        field(4; "Documentation Accepted"; Boolean)
        {
        }
        field(5; "Date Received"; Date)
        {
        }
    }
    keys
    {
        key(Key1; "Item No.", Type, "Vendor No.", "Date Received")
        {
            Clustered = true;
        }
        key(Key2; "Vendor No.")
        {
        }
    }
    fieldgroups
    {
    }
}
