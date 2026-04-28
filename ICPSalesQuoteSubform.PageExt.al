pageextension 50004 ICPSalesQuoteSubform extends "Sales Quote Subform"
{
    layout
    {
        addafter("Amount Including VAT")
        {
            field("Lead Time"; Rec."Lead Time")
            {
                Caption = 'DE Lead Time';
                ApplicationArea = Basic, Suite;
                ToolTip = 'Enter Lead Time';
            }
        }
    }
}
