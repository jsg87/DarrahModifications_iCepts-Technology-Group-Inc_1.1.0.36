PageExtension 50238 ICPSalesOrderShipmentList extends "Sales Order Shipment List"
{
    actions
    {
        addfirst(processing)
        {
            group(ActionGroup1000000001)
            {
                action("<Action1240080000>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Pick Ticket - PreProcess';
                    Promoted = true;
                    PromotedCategory = Process;
                //BCupgrade DRS     RunObject = Report "Pick Ticket Pre-Process";
                }
            }
        }
    }
}
