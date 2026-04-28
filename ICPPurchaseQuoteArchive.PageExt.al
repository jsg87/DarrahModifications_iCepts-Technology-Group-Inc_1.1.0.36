PageExtension 50186 ICPPurchaseQuoteArchive extends "Purchase Quote Archive"
{
    actions
    {
        addfirst(processing)
        {
            action(RestoreDocument)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Restore';
                Promoted = true;
                PromotedCategory = Process;
            }
        }
    }
}
