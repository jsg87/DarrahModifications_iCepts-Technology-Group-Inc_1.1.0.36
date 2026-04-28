PageExtension 50220 ICPAdministratorRoleCenter extends "Administrator Role Center"
{
    actions
    {
        addafter("Check on Ne&gative Inventory")
        {
            action("Point of Sales with BOM")
            {
                ApplicationArea = Basic, Suite;
            //BCUpgrade DRS    RunObject = Report "Point of Sales with BOM";
            }
            action("Inside Sales Commissions")
            {
                ApplicationArea = Basic, Suite;
                RunObject = Report "Inside Sales Commission";
            }
            action("Profit Margin")
            {
                ApplicationArea = Basic, Suite;
                RunObject = Report "Profit Margin";
            }
            action("Cost of Insurance Status")
            {
                ApplicationArea = Basic, Suite;
            }
            action("Bank Acct - Check Details-Vendor")
            {
                ApplicationArea = Basic, Suite;
                RunObject = Report "Bank Acct - Check Details - V";
            }
            action("Darrah Tax Details")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
