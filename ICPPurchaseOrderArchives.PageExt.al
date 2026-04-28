PageExtension 50234 ICPPurchaseOrderArchives extends "Purchase Order Archives"
{
    layout
    {
        addafter("Vendor Authorization No.")
        {
            field("Receiver Comment"; Rec."Receiver Comment")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
