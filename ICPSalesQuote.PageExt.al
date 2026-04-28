PageExtension 50111 ICPSalesQuote extends "Sales Quote"
{
    layout
    {
        addafter("Document Date")
        {
            field("Shipment Date1"; Rec."Shipment Date")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Shipment Date';
            }
        }
        addafter("Salesperson Code")
        {
            field("Salesperson 2"; Rec."Salesperson 2")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Status)
        {
            field("Sales Quote Closed"; Rec."Sales Quote Closed")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quote Closed';
                Importance = Standard;
                ToolTip = '<> ';
            }
            field("Order Received"; Rec."Order Received")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Order Received';
            }
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Shipping Agent Service Code")
        {
            field("Cust. Shipping Acct. No."; Rec."Cust. Shipping Acct. No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        moveafter("Sell-to Customer No."; "Sell-to Contact No.")
        moveafter("Sell-to Contact"; "Order Date")
    }
}
