PageExtension 50115 ICPSalesList extends "Sales List"
{
    layout
    {
        addfirst(Control1)
        {
            field("Document Type"; Rec."Document Type")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("No.")
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Status)
        {
            field(Amount; Rec.Amount)
            {
                ApplicationArea = Basic, Suite;
            }
        }
        moveafter("Sell-to Customer Name"; Status)
    }
}
