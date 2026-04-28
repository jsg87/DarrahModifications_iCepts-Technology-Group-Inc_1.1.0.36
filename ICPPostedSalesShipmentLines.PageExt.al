PageExtension 50172 ICPPostedSalesShipmentLines extends "Posted Sales Shipment Lines"
{
    layout
    {
        addafter("Quantity Invoiced")
        {
            field("Item Shpt. Entry No."; Rec."Item Shpt. Entry No.")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Displays the Item Shipment Entry No. associated with this Posted Sales Shipment Line';
            }
        }
    }
}
