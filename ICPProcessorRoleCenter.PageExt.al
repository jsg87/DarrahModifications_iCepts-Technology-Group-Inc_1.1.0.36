PageExtension 50217 ICPProcessorRoleCenter extends "Order Processor Role Center"
{
    actions
    {
        modify("Item Journals")
        {
            Visible = false;
        }
        modify(SalesJournals)
        {
            Visible = false;
        }
        modify(CashReceiptJournals)
        {
            Visible = false;
        }
        addafter("Sales Return Orders")
        {
            action("Closed Sales Return Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Closed Sales Return Orders';
                RunObject = Page "Closed Sales Return Order List";
            }
            action("<Action19>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Requisition Worksheets';
                RunObject = Page "Req. Wksh. Names";
                RunPageView = where("Template Type"=const("Req."), Recurring=const(false));
            }
            action("<Action7>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
        }
        addafter(Customers)
        {
            action(Contacts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Contacts';
                RunObject = Page "Contact List";
            }
            action("<Action85>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
            }
            action("<Action1100768019>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Jobs';
                RunObject = Page "Job List";
            }
        }
        addfirst("Posted Documents")
        {
            action("<Action4200>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quote Archives';
                RunObject = Page "Sales Quote Archives";
            }
            action("<Action4100>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Order Archives';
                RunObject = Page "Sales Order Archives";
            }
        }
        addafter("Posted Sales Invoices")
        {
            action("<Action4300>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Order Archives';
                RunObject = Page "Purchase Order Archives";
            }
        }
        addlast(Reports)
        {
            action("<Action1000000012>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inside Sales Commission';
                RunObject = Report "Inside Sales Commission";
            }
            action("Promised Date Performance")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Promised Date Performance';
                Image = "Report";
                RunObject = Report "Promised Date Performance";
            }
            action("Vendor Delivery Performance")
            {
                ApplicationArea = Basic, Suite;
                Image = "Report";
                RunObject = Report "Vendor Delivery Performance";
            }
        }
    }
}
