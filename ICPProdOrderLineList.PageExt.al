PageExtension 50190 ICPProdOrderLineList extends "Prod. Order Line List"
{
    layout
    {
        addafter("Remaining Quantity")
        {
            field("Remaining Qty. (Base)"; Rec."Remaining Qty. (Base)")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
