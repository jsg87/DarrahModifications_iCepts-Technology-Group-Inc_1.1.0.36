PageExtension 50210 ICPPurchaseReturnOrderSubform extends "Purchase Return Order Subform"
{
    layout
    {
        addafter(Description)
        {
            field(Disposition; Rec.Disposition)
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
