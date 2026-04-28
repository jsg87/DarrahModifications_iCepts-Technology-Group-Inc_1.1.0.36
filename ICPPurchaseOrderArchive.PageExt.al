PageExtension 50187 ICPPurchaseOrderArchive extends "Purchase Order Archive"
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
