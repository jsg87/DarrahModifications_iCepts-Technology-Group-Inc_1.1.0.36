PageExtension 50119 ICPPurchaseInvoice extends "Purchase Invoice"
{
    layout
    {
        addafter("Job Queue Status")
        {
            field("Your Reference"; Rec."Your Reference")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Your Reference';
            }
        }
    }
}
