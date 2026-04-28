PageExtension 50120 ICPPurchaseCreditMemo extends "Purchase Credit Memo"
{
    layout
    {
        addafter(Status)
        {
            field("Your Reference"; Rec."Your Reference")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Your Reference';
            }
        }
    }
}
