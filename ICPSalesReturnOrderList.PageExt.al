PageExtension 50228 ICPSalesReturnOrderList extends "Sales Return Order List"
{
    Caption = 'All Sales Return Orders';

    layout
    {
        addafter("Amount Including VAT")
        {
            field("Sales Return Closed"; Rec."Sales Return Closed")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Sales Return Closed-not Posted"; Rec."Sales Return Closed-not Posted")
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
                Caption = 'Close Sales &Return';

                trigger OnAction()
                var
                    ReleaseSalesDoc: Codeunit "ICPReleaseSalesDocument";
                begin
                    //START DE24.1
                    ReleaseSalesDoc.CloseSalesReturn(Rec);
                    CurrPage.Update;
                //FINISH DE24.1
                end;
            }
            separator(Action1000000001)
            {
            }
        }
    }
}
