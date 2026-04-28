PageExtension 50146 ICPPostedSalesShipments extends "Posted Sales Shipments"
{
    layout
    {
        addafter("Salesperson Code")
        {
            field("Order No."; Rec."Order No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        modify(Control1900383207) //Links
        {
            visible = true;
        }
    }
    actions
    {
        addafter("Co&mments")
        {
            action("<Action1000000002>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'UPS Shipment';
                Image = Ship;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "UPS Viewing Shipments";
                RunPageLink = Shipment_No=field("No.");
                RunPageView = sorting(Shipment_No);
            }
            action("<Action1000000000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'UPS Tracking';
                Image = Ship;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "UPS Tracking List";
                RunPageLink = Shipment_No=field("No.");
                RunPageView = sorting(Void_Indicator, Shipment_No, Tracking_No);
            }
        }
        addafter("Shipping Labels")
        {
            action("Customer Shipping Labels")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Shipping Labels';

                trigger OnAction()
                begin
                    Rec.SetRange("No.", Rec."No.");
                    Report.Run(Report::"Customer Shipping Label", true, true, Rec);
                    Rec.SetRange("No.");
                end;
            }
        }
    }
}
