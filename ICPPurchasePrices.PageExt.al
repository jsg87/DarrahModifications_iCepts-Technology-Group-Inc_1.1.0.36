PageExtension 50211 ICPPurchasePrices extends "Purchase Prices"
{
    layout
    {
        addafter("Ending Date")
        {
            field("Lead Time"; Rec."Lead Time")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Quote Date"; Rec."Quote Date")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Quote No."; Rec."Quote No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("User ID"; Rec."User ID")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Max Quantity"; Rec."Max Quantity")
            {
                ApplicationArea = Basic, Suite;
            }
            field(Notes; Rec.Notes)
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
