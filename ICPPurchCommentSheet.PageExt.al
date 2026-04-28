pageextension 50002 ICPPurchCommentSheet extends "Purch. Comment Sheet"
{
    layout
    {
        addafter(Comment)
        {
            field("Print On PO Acknowledgement"; Rec."Print On PO Acknowledgement")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Set Print on Purchase Acknowledgement';
            }
            field("Print On Purch. Return Order"; Rec."Print On Purch. Return Order")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Set Print On Purch. Return Order';
            }
        }
    }
}
