PageExtension 50196 ICPShippingAgentServices extends "Shipping Agent Services"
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
