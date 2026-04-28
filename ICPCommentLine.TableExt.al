tableextension 50001 ICPCommentLine extends "Comment Line"
{
    fields
    {
        field(50000; SalesHeaderComment; Boolean)
        {
            Caption = 'SalesHeaderComment';
            DataClassification = ToBeClassified;
        }
        field(50001; PurchHeaderComment; Boolean)
        {
            Caption = 'PurchHeaderComment';
            DataClassification = ToBeClassified;
        }
        field(50002; PrintOnQuote; Boolean) //RFM10555
        {
            Caption = 'PrintOnQuote';
            DataClassification = ToBeClassified;
        }
        field(50003; PrintOnPickTicket; Boolean) //RFM10555
        {
            Caption = 'PrintOnPickTicket';
            DataClassification = ToBeClassified;
        }
        field(50004; PrintOnOrderConfirmation; Boolean) //RFM10555
        {
            Caption = 'PrintOnOrderConfirmation';
            DataClassification = ToBeClassified;
        }
        field(50005; PrintOnShipment; Boolean) //RFM10555
        {
            Caption = 'PrintOnShipment';
            DataClassification = ToBeClassified;
        }
        field(50006; PrintOnInvoice; Boolean) //RFM10555
        {
            Caption = 'PrintOnInvoice';
            DataClassification = ToBeClassified;
        }
        field(50007; PrintOnCreditMemo; Boolean) //RFM10555
        {
            Caption = 'PrintOnCreditMemo';
            DataClassification = ToBeClassified;
        }
        field(50008; PrintOnReturnAuthorization; Boolean) //RFM10555
        {
            Caption = 'PrintOnReturnAuthorization';
            DataClassification = ToBeClassified;
        }
        field(50009; PrintOnReturnReceipt; Boolean) //RFM10555
        {
            Caption = 'PrintOnReturnReceipt';
            DataClassification = ToBeClassified;
        }
    }
}
