PageExtension 50137 ICPPostedSalesShptSubform extends "Posted Sales Shpt. Subform"
{
    layout
    {
        modify(Type)
        {
            Editable = false;
        }
        //Unsupported feature: Property Modification (SourceExpr) on ""Promised Delivery Date"(Control 28)".
        //Unsupported feature: Property Modification (Name) on ""Promised Delivery Date"(Control 28)".
        //Unsupported feature: Property Deletion (Visible) on ""Job No."(Control 38)".
        addafter(Description)
        {
            field("Print Comment on Invoice"; Rec."Print Comment on Invoice")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
//Unsupported feature: Property Deletion (Editable).
}
