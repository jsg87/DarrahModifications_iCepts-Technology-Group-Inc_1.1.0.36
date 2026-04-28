TableExtension 50183 ICPNonstockItem extends "Nonstock Item"
{
    fields
    {
        field(50000; "Def. Gen. Prod. Posting Group"; Code[10])
        {
            Description = 'Added by CC 05/25/11';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(50001; "Def. Inventory Posting Group"; Code[10])
        {
            Description = 'Added by CC 05/25/11';
            TableRelation = "Inventory Posting Group".Code;
        }
        field(50002; "Def. Tax Group Code"; Code[10])
        {
            Caption = 'Def. Tax Group Code';
            Description = 'Added by CC 05/25/11';
            TableRelation = "Tax Group".Code;
        }
    }
}
