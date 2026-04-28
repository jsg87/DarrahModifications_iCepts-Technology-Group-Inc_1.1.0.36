TableExtension 50149 ICPGenProductPostingGroup extends "Gen. Product Posting Group"
{
    fields
    {
        field(50000; "Default Manufacturer Code"; Code[10])
        {
            Description = 'IC';
            TableRelation = Manufacturer.Code;
        }
    }
}
