PageExtension 50147 ICPPostedSalesCreditMemos extends "Posted Sales Credit Memos"
{
    layout
    {
        //Unsupported feature: Property Insertion (Visible) on ""Currency Code"(Control 37)".
        addafter("Currency Code")
        {
            field("Return Order No."; Rec."Return Order No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
