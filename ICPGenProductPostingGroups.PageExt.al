PageExtension 50157 ICPGenProductPostingGroups extends "Gen. Product Posting Groups"
{
    layout
    {
        addafter("Auto Insert Default")
        {
            field("Default Manufacturer Code"; Rec."Default Manufacturer Code")
            {
                ApplicationArea = Basic, Suite;
                Lookup = true;
            }
        }
    }
}
