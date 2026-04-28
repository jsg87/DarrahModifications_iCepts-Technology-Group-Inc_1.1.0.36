PageExtension 50134 ICPGeneralLedgerSetup extends "General Ledger Setup"
{
    layout
    {
        addafter("Show Amounts")
        {
            field("Amount Decimal Places"; Rec."Amount Decimal Places")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Amount Rounding Precision"; Rec."Amount Rounding Precision")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Unit-Amount Decimal Places"; Rec."Unit-Amount Decimal Places")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Unit-Amount Rounding Precision"; Rec."Unit-Amount Rounding Precision")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
