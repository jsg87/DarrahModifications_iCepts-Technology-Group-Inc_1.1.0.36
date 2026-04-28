PageExtension 50209 ICPPurchaseReturnOrder extends "Purchase Return Order"
{
    layout
    {
        addafter(Status)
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
        addafter(Control62)
        {
            field("Shipment Method Code"; Rec."Shipment Method Code")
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
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    //START DE31.1
                    //BCUpgrade DRS   ReleasePurchDoc.ClosePurchReturn(Rec);
                    CurrPage.Update;
                //FINISH DE31.1
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        //DE31 START
        IF rec."Purchase Return Closed" THEN CurrPage.EDITABLE(FALSE)
        ELSE
            CurrPage.EDITABLE(TRUE);
    //DE31 FINISH    
    end;
}
