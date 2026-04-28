pageextension 50001 ICPCommentSheet extends "Comment Sheet"
{
    layout
    {
        addafter(Comment)
        {
            field(SalesHeaderComment; Rec.SalesHeaderComment)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Sales Header Comment';
            }
            field(PurchHeaderComment; Rec.PurchHeaderComment)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Purchase Header Comment';
            }
            field(PrintOnQuote; Rec.PrintOnQuote) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Quote';
            }
            field(PrintOnPickTicket; Rec.PrintOnPickTicket) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Pick Ticket';
            }
            field(PrintOnOrderConfirmation; Rec.PrintOnOrderConfirmation) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Order Confirmation';
            }
            field(PrintOnShipment; Rec.PrintOnShipment) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Shipment';
            }
            field(PrintOnInvoice; Rec.PrintOnInvoice) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Invoice';
            }
            field(PrintOnCreditMemo; Rec.PrintOnCreditMemo) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Credit Memo';
            }
            field(PrintOnReturnAuthorization; Rec.PrintOnReturnAuthorization) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Return Authorization';
            }
            field(PrintOnReturnReceipt; Rec.PrintOnReturnReceipt) //RFM10555
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Print Comment On Return Receipt';
            }
        }
    }
}
