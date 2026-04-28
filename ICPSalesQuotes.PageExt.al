PageExtension 50226 ICPSalesQuotes extends "Sales Quotes"
{
    layout
    {
        addafter(Status)
        {
            field("Outstanding Amount ($)"; Rec."Outstanding Amount ($)")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
