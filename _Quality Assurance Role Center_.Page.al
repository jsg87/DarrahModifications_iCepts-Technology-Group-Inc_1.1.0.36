Page 50028 "Quality Assurance Role Center"
{
    // //FP  Added 2 new Customer reports to button
    // //BSP  Added Business Snapshot History to Home Button
    // //DE7  Modified Look and feel of Role Center
    //     Removed Business Snapshot
    // 
    // //DE  Julia Baxter -- July 29, 2011
    // Added 3 reports to the Role Center Page Action Reports
    // 
    // //DE  Julia Baxter -- Jan 29, 2012 : Added Vendors to Home
    // DE24 Apr 23, 2012 - Jane Feger - Added Closed Sales Return Orders
    // DE27 June 25 2012 - Jane Feger - Added Promised Day Shipment reports
    // DE July 27 2012 - Jane Feger - Added Posted Sales Credit Memos
    // DE31 Aug 8 2012 - Jane Feger - Added Sales/Purch Return Orders
    // DE35 Nov 2 2012 - Jane Feger - Added Inspection Checklist and Posted Inspection Checklist
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724708)
            {
                part(Control1905989608; "My Items")
                {
                    ApplicationArea = Basic, Suite;
                }
                systempart(Control1901377608; MyNotes)
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
        area(reporting)
        {
            action("Customer - &Order Summary")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer - &Order Summary';
                RunObject = Report "Customer - Order Summary";
            }
            action("Top __ Customer List")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Top __ Customer List';
            //BCUpgrade DRS  RunObject = Report "Top __ Customer List";
            }
            action("Customer/Item Statistics")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer/Item Statistics';
                RunObject = Report "Customer/Item Statistics";
            }
            separator(Action17)
            {
            }
            action("Cust./Item Stat. by Salespers.")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cust./Item Stat. by Salespers.';
                RunObject = Report "Cust./Item Stat. by Salespers.";
            }
            action("List Price Sheet")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'List Price Sheet';
                RunObject = Report "List Price Sheet V16";
            }
            action("<Action1000000007>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Order Detail';
                RunObject = Report "Customer - Order Detail";
            }
            separator(Action22)
            {
            }
            action("Inventory - Sales &Back Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inventory - Sales &Back Orders';
                RunObject = Report "Inventory - Sales Back Orders";
            }
            action("Sales Order Status")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Order Status';
                RunObject = Report "Sales Order Status";
            }
            separator(Action1100768000)
            {
            }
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
                RunObject = Report "Promised Date Performance";
            }
            action("<Action1240070003>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Promised Date Perform. by Item';
                RunObject = Report "Promised Date Perform. by Item";
            }
        }
        area(embedding)
        {
            action("<Action1100768019>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Jobs';
                RunObject = Page "Job List";
            }
            action("Sales Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
            }
            action("<Action1100768082>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'All Sales Return Orders';
                RunObject = Page "Sales Return Order List";
            }
            action("<Action1240070002>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Open Sales Return Orders';
                RunObject = Page "Open Sales Return Order List";
            }
            action("<Action1240070000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Closed Sales Return Orders';
                RunObject = Page "Closed Sales Return Order List";
            }
            action("<Action7>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'All Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action("<Action1100768050>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
            }
            action("Open Purch Return Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Open Purch Return Orders';
                RunObject = Page "Open Purchase Ret. Order List";
            }
            action("<Action1240070001>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Closed Purch Return Orders';
                RunObject = Page "Closed Purch Return Order List";
            }
            action(Items)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Items';
                RunObject = Page "Item List";
            }
            action(Customers)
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
            action("<Action85>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
            }
            action("<Action1240070012>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inspection Checklist';
                RunObject = Page "Inspection Checklist";
            }
            action("<Action1240070013>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Inspection Checklist';
                RunObject = Page "Posted Inspection Checklist";
            }
        }
        area(sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;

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
                action("Sales Return Order Archives")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Return Order Archives';
                    RunObject = Page "Sales List Archive";
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("<Action1240070004>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("<Action4300>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Purchase Order Archives';
                    RunObject = Page "Purchase Order Archives";
                }
                action("<Action4500>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
            }
        }
        area(processing)
        {
            separator(Action48)
            {
            Caption = 'New';
            IsHeader = true;
            }
            action("Sales &Order")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Order';
                Image = Document;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Order";
                RunPageMode = Create;
            }
            action("Sales &Return Order")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Return Order';
                Image = ReturnOrder;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Return Order";
                RunPageMode = Create;
            }
            separator(Action45)
            {
            Caption = 'History';
            IsHeader = true;
            }
            action("Navi&gate")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Navi&gate';
                Image = Navigate;
                RunObject = Page Navigate;
            }
            separator(Action1020000)
            {
            Caption = 'Customer';
            IsHeader = true;
            }
            action("Order Status")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Order Status';
                RunObject = Page "Customer List - Order Status";
            }
        }
    }
}
