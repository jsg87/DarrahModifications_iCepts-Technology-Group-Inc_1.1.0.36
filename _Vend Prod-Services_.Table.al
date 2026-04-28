Table 50011 "Vend Prod-Services"
{
    DrillDownPageID = "Vend Prod-Services";
    LookupPageID = "Vend Prod-Services";

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(10; "Prod Service"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Product - Services";
        }
        field(15; Price; Option)
        {
            OptionCaption = ' ,Excellent,Good,Neutral,Poor';
            OptionMembers = " ", Excellent, Good, Neutral, Poor;
        }
        field(20; "Lead Time"; Option)
        {
            OptionCaption = ' ,Excellent,Good,Neutral,Poor';
            OptionMembers = " ", Excellent, Good, Neutral, Poor;
        }
        field(25; Quality; Option)
        {
            OptionCaption = ' ,Excellent,Good,Neutral,Poor';
            OptionMembers = " ", Excellent, Good, Neutral, Poor;
        }
        field(30; "Quality Standard"; Option)
        {
            OptionCaption = ' ,ISC9001';
            OptionMembers = " ", ISC9001;
        }
    }
    keys
    {
        key(Key1; "Vendor No.", "Prod Service")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
