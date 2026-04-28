TableExtension 50155 ICPSalesReceivablesSetup extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Default Shipment Date"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Work Date", "No Date";
        }
        field(50002; "Margin % Test"; Decimal)
        {
            Description = 'DE12.3';
        }
        field(50003; "Activate UPS Integration"; Boolean)
        {
            Description = 'DE58';
        }
        field(50004; "Company Name for UPS"; Code[50])
        {
            Description = 'DE58';
        }
    }
}
