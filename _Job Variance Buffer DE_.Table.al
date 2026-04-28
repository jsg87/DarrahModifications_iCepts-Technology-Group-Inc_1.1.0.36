Table 50015 "Job Variance Buffer DE"
{
    fields
    {
        field(10; "Job No."; Code[20])
        {
        }
        field(15; "Job Task No."; Code[20])
        {
        }
        field(20; Type; Option)
        {
            OptionCaption = 'Resource,Item,G/L Account,Text';
            OptionMembers = Resource, Item, "G/L Account", Text;
        }
        field(30; "No."; Code[20])
        {
        }
        field(35; "Job Contract Entry No."; Integer)
        {
        }
        field(40; Description; Text[50])
        {
        }
        field(60; "Orig Est Qty"; Decimal)
        {
        }
        field(70; "Job Plan Qty"; Decimal)
        {
        }
        field(80; "Usage Qty"; Decimal)
        {
        }
        field(90; "Orig Est Unit Cost"; Decimal)
        {
        }
        field(100; "Job Plan Unit Cost"; Decimal)
        {
        }
        field(110; "Usage Unit Cost"; Decimal)
        {
        }
        field(120; "Orig Est Ext Cost"; Decimal)
        {
        }
        field(130; "Job Plan Ext Cost"; Decimal)
        {
        }
        field(140; "Usage Ext Cost"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Job No.", Type, "No.", "Job Contract Entry No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
