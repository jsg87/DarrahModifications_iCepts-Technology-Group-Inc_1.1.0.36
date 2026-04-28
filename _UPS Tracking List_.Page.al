Page 50040 "UPS Tracking List"
{
    Editable = false;
    PageType = List;
    SourceTable = UPSTrackingTable;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Void_Indicator; Rec.Void_Indicator)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Shipment_No; Rec.Shipment_No)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Customer_PO_No; Rec.Customer_PO_No)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Customer_PO_No';
                }
                field(Tracking_No; Rec.Tracking_No)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Shipment_Cost; Rec.Shipment_Cost)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("VoidIndicator"; Rec.Void_Indicator)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Voided';
                }
            }
        }
    }
    actions
    {
    }
}
