PageExtension 50236 ICPCreditCollectionsMgrRC extends "Credit & Collections Mgr. RC"
{
    actions
    {
        modify(Approvals)
        {
            Visible = false;
        }
        modify(Balance)
        {
            Visible = false;
        }
        modify("Unlimited Credit")
        {
            Visible = false;
        }
        modify("Limited Credit")
        {
            Visible = false;
        }
        modify("Invoices by Due Date")
        {
            Visible = false;
        }
        modify("Sales Orders")
        {
            Visible = false;
        }
        modify("Sales Return Orders")
        {
            Visible = false;
        }
        modify("Sales Invoices")
        {
            Visible = false;
        }
        modify("Finance Charge Memos")
        {
            Visible = false;
        }
        addafter(Customers)
        {
            action(Contacts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Contacts';
                RunObject = Page "Contact List";
            }
        }
    }
}
