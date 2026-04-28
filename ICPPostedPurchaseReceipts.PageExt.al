PageExtension 50148 ICPPostedPurchaseReceipts extends "Posted Purchase Receipts"
{
    layout
    {
        addafter("Ship-to Contact")
        {
            field("Order No."; Rec."Order No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
