PageExtension 50208 ICPSalesReturnOrderSubform extends "Sales Return Order Subform"
{
    layout
    {
        //Unsupported feature: Property Modification (SourceExpr) on ""Promised Delivery Date"(Control 80)".
        //Unsupported feature: Property Modification (Name) on ""Promised Delivery Date"(Control 80)".
        addafter("Location Code")
        {
            field("Return Action"; Rec."Return Action")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Return/Restock"; Rec."Return/Restock")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
