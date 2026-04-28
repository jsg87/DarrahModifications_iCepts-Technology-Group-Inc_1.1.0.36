PageExtension 50150 ICPPostedPurchaseCreditMemos extends "Posted Purchase Credit Memos"
{
    layout
    {
        //Unsupported feature: Property Insertion (Visible) on ""Currency Code"(Control 35)".
        addafter("Buy-from Vendor Name")
        {
            field("Return Order No."; Rec."Return Order No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
