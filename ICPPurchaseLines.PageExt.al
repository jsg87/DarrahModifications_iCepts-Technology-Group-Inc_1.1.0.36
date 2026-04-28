PageExtension 50171 ICPPurchaseLines extends "Purchase Lines"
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
        addafter(Quantity)
        {
            field("Outstanding Qty. (Base)"; Rec."Outstanding Qty. (Base)")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Amt. Rcd. Not Invoiced (LCY)")
        {
            field("Qty. Rcd. Not Invoiced"; Rec."Qty. Rcd. Not Invoiced")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Displays the Quantity on the Line that has been recevied but not yet invoiced. ';
            }
            field("Adj. Delivery Date"; Rec."Adj. Delivery Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
