PageExtension 50152 ICPJobJournal extends "Job Journal"
{
    layout
    {
        //Unsupported feature: Property Deletion (Visible) on ""Gen. Bus. Posting Group"(Control 32)".
        addafter("Job Task No.")
        {
            field("Parent Item No."; Rec."Parent Item No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
