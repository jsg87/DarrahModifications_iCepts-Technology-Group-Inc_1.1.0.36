PageExtension 50104 ICPGLAccountCard extends "G/L Account Card"
{
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field("Inventory Posting Group"; Rec."Inventory Posting Group")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
