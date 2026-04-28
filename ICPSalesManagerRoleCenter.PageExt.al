PageExtension 50216 ICPSalesManagerRoleCenter extends "Sales Manager Role Center"
{
    actions
    {
        addafter("Salesperson Commissions")
        {
            action("Sales Quote Tracking")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quote Tracking';
                RunObject = Report "Sales Quote Tracking";
            }
        }
    }
}
