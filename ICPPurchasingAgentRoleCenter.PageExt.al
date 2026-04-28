PageExtension 50218 ICPPurchasingAgentRoleCenter extends "Purchasing Agent Role Center"
{
    actions
    {
        modify("Purchase Invoices")
        {
            Visible = false;
        }
        modify("Purchase Credit Memos")
        {
            Visible = false;
        }
        modify("Stockkeeping Units")
        {
            Visible = false;
        }
        modify("Item Journals")
        {
            Visible = false;
        }
        modify("Purchase Journals")
        {
            Visible = false;
        }
        modify(SubcontractingWorksheets)
        {
            Visible = false;
        }
        modify("Standard Cost Worksheets")
        {
            Visible = false;
        }
        modify("Posted Assembly Orders")
        {
            Visible = false;
        }
        addafter("Purchase Advice")
        {
            action("Items Received by Day")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Items Received by Day';
                RunObject = Report "Items Received by Day";
            }
            action("Promised Date Performance")
            {
                ApplicationArea = Basic, Suite;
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
        addafter(Vendors)
        {
            action("<Action26>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customers';
                RunObject = Page "Customer List";
            }
            action(Contacts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Contacts';
                RunObject = Page "Contact List";
            }
        }
        addafter(Items)
        {
            action(Jobs)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Jobs';
                RunObject = Page "Job List";
            }
        }
        addafter("Catalog Items")
        {
            action("<Action1100768081>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Item Journals';
                RunObject = Page "Item Journal Batches";
                RunPageView = where("Template Type"=const(Item), Recurring=const(false));
            }
            action("<Action1100768116>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Job Journals';
                RunObject = Page "Job Journal Batches";
                RunPageView = sorting("Journal Template Name", Name)where(Recurring=const(false));
            }
        }
        addafter(RequisitionWorksheets)
        {
            action(Compliance)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Compliance';
                RunObject = Page "Compliance List";
            }
        }
        addfirst("Posted Documents")
        {
            action("<Action40>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Order Archives';
                RunObject = Page "Sales Order Archives";
            }
            action("<Action4100>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Sales Shipments';
                RunObject = Page "Posted Sales Shipments";
            }
            action("<Action4200>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Quote Archives';
                RunObject = Page "Purchase Quote Archives";
            }
            action("<Action4300>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Order Archives';
                RunObject = Page "Purchase Order Archives";
            }
            action("<Action1000000005>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Return Order Archives';
                RunObject = Page "Purchase List Archive";
            }
        }
        addafter("Posted Purchase Credit Memos")
        {
            action("Posted Sales Invoices")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Sales Invoices';
                RunObject = Page "Posted Sales Invoices";
            }
        }
        addafter("Item &Journal")
        {
            action("<Action1100768204>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Job Usage Journal';
                RunObject = Page "Job Journal";
            }
        }
    }
}
