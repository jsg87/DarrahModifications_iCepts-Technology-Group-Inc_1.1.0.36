PageExtension 50110 ICPItemJournal extends "Item Journal"
{
    layout
    {
        //Unsupported feature: Property Deletion (Visible) on ""Bin Code"(Control 65)".
        //Unsupported feature: Property Deletion (Visible) on ""Gen. Bus. Posting Group"(Control 45)".
        addafter("Variant Code")
        {
            field("Serial No. Item"; Rec."Serial No. Item")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Reason Code")
        {
            field("Adj. Comment"; Rec."Adj. Comment")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        moveafter("Salespers./Purch. Code"; "Reason Code")
    }
}
