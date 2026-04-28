pageextension 50100 ICPShipToAddress extends "Ship-to Address"
{
    actions
    {
        addlast(navigation)
        {
            action(ShippingAgents)
            {
                Caption = 'Shipping Agents';
                ApplicationArea = All;
                ToolTip = 'Shipping Agents';
                RunObject = Page "Customer Shipping Agents";
                RunPageLink = "Customer No."=field("Customer No."), "Ship-To Code"=field(code);
            }
        }
    }
}
