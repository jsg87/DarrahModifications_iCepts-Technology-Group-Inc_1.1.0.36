PageExtension 50191 ICPProdOrderCompLineList extends "Prod. Order Comp. Line List"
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
