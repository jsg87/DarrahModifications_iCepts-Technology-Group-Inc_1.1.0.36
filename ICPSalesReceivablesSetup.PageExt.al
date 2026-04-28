PageExtension 50161 ICPSalesReceivablesSetup extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Ignore Updated Addresses")
        {
            group("UPS Integration")
            {
                Caption = 'UPS Integration';

                field("Activate UPS Integration"; Rec."Activate UPS Integration")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Company Name for UPS"; Rec."Company Name for UPS")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
        addafter("Dynamics 365 Sales")
        {
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Margin % Test"; Rec."Margin % Test")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
}
