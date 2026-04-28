PageExtension 50232 ICPPurchaseReturnOrderList extends "Purchase Return Order List"
{
    layout
    {
        //Unsupported feature: Property Modification (Name) on ""Pay-to Post Code"(Control 33)".
        addafter("Amount Including VAT")
        {
            field("Purchase Return Closed"; Rec."Purchase Return Closed")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Purch. Ret. Closed-Not Posted"; Rec."Purch. Ret. Closed-Not Posted")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    actions
    {
        addafter(Reopen)
        {
            action("<Action1240070000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Close Purchase &Return';

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit ICPReleasePurchaseDocument;
                begin
                    //START DE31.1
                    ReleasePurchDoc.ClosePurchReturn(Rec);
                    CurrPage.Update;
                //FINISH DE31.1
                end;
            }
        }
    }
}
