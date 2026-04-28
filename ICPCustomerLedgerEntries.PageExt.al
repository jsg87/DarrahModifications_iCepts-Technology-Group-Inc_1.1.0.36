PageExtension 50106 ICPCustomerLedgerEntries extends "Customer Ledger Entries"
{
    layout
    {
        addafter("Pmt. Disc. Tolerance Date")
        {
            field(DaysUntilDueDate; DaysUntilDueDate)
            {
                ApplicationArea = Basic, Suite;
                BlankZero = true;
                Caption = 'Days Until Due Date';
            }
        }
    }
    actions
    {
        addafter("Ent&ry")
        {
            action(FPShowDoc)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&ShowDoc';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
        }
    }
    trigger OnAfterGetRecord()
    Begin
        //DE14 START
        DaysUntilDueDate:=0;
        IF rec."Document Type" = rec."Document Type"::Invoice THEN IF rec."Remaining Amount" <> 0 THEN DaysUntilDueDate:=rec."Due Date" - WORKDATE;
    //DE14 FINISH
    End;
    var DaysUntilDueDate: Integer;
}
