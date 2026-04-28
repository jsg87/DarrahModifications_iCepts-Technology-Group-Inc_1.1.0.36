pageextension 50169 ICPSalesLines extends "Sales Lines"
{
    layout
    {
        addafter("Shipment Date")
        {
            field("DE Promised Shipment Date"; Rec."DE Promised Shipment Date")
            {
                ApplicationArea = Basic, Suite;
            }
            field("DE Planned Shipment Date"; Rec."DE Planned Shipment Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addfirst(Control1)
        {
            field("Requested Delivery Date"; Rec."Requested Delivery Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Sell-to Customer No.")
        {
            field("Customer Name"; Rec."Customer Name")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("No.")
        {
            field("Rev. No."; Rec."Rev. No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Quantity)
        {
            field("Outstanding Qty. (Base)"; Rec."Outstanding Qty. (Base)")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Qty. Shipped Not Invoiced"; Rec."Qty. Shipped Not Invoiced")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Shipped Not Invoiced"; Rec."Shipped Not Invoiced")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Outstanding Quantity")
        {
            field("Outstanding Amount"; Rec."Outstanding Amount")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
