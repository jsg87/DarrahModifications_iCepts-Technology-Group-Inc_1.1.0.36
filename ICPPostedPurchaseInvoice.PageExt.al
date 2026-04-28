PageExtension 50143 ICPPostedPurchaseInvoice extends "Posted Purchase Invoice"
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
