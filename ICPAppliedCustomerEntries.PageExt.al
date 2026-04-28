PageExtension 50124 ICPAppliedCustomerEntries extends "Applied Customer Entries"
{
    actions
    {
        addafter("&Navigate")
        {
            action(ShowDocument)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Show Doc.';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
        }
    }
}
