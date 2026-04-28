PageExtension 50121 ICPPurchaseList extends "Purchase List"
{
    layout
    {
        addafter("Buy-from Vendor Name")
        {
            field("Expected Receipt Date"; Rec."Expected Receipt Date")
            {
                ApplicationArea = Basic, Suite;
            }
            field(Status; Rec.Status)
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Purchaser Code")
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
