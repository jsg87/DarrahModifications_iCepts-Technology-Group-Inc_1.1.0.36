pageextension 50103 ICPVendorCard extends "Vendor Card"
{
    layout
    {
        addafter("Purchaser Code")
        {
            field("Minimum Order Amt."; Rec."Minimum Order Amt.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Prices Including VAT")
        {
            field("Cert of Insurance on File-COI"; Rec."Cert of Insurance on File-COI")
            {
                ApplicationArea = Basic, suite;
            }
            field("COI Expiration Date"; Rec."COI Expiration Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
