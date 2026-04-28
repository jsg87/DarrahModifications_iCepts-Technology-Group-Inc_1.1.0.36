PageExtension 50170 ICPRequisitionLines extends "Requisition Lines"
{
    layout
    {
        addafter("No.")
        {
            field("Rev. No."; Rec."Rev. No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
