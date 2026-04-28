PageExtension 50175 ICPDetailedCustLedgEntries extends "Detailed Cust. Ledg. Entries"
{
    actions
    {
        addafter("F&unctions")
        {
            action(ShowDocument)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Show Doc.';
                Promoted = true;
                PromotedCategory = Process;
            }
        }
    }
}
