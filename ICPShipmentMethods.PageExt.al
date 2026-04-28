PageExtension 50102 ICPShipmentMethods extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("UPS Code"; Rec."UPS Code")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
