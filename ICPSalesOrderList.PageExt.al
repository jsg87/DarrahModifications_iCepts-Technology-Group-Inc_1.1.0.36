PageExtension 50229 ICPSalesOrderList extends "Sales Order List"
{
    layout
    {
        //Unsupported feature: Property Insertion (Importance) on ""External Document No."(Control 17)".
        addafter("No.")
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("External Document No.")
        {
            field("Web Site Order"; Rec."Web Site Order")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Status)
        {
            field("Order Date"; Rec."Order Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Amount Including VAT")
        {
            field("Outstanding Amount ($)"; Rec."Outstanding Amount ($)")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        moveafter("External Document No."; Status)
    }
    actions
    {
        //Unsupported feature: Property Insertion (Visible) on ""Create Inventor&y Put-away/Pick"(Action 100)".
        //Unsupported feature: Property Insertion (Visible) on ""Create &Whse. Shipment"(Action 1102601043)".
        addafter("Create &Warehouse Shipment")
        {
            action("<Action1240080000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pick Ticket - PreProcess';
                Promoted = true;
                PromotedCategory = Process;
            //V=BCupgrade DRS    RunObject = Report "Pick Ticket Pre-Process";
            }
        }
        addafter("Sales Reservation Avail.")
        {
            action("Outstanding Sales Order Aging")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Outstanding Sales Order Aging';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "Outstanding Sales Order Aging";
            }
            action("Outstanding Sales Order Status")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Outstanding Sales Order Status';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "Outstanding Sales Order Status";
            }
        }
    }
}
