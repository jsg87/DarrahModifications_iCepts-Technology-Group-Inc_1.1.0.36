PageExtension 50141 ICPPostedPurchaseReceipt extends "Posted Purchase Receipt"
{
    layout
    {
        addafter("Purchaser Code")
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
