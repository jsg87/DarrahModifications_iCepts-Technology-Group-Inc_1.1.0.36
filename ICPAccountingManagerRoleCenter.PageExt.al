PageExtension 50214 ICPAccountingManagerRoleCenter extends "Accounting Manager Role Center"
{
    actions
    {
        //Unsupported feature: Property Modification (RunObject) on ""&Account Schedule"(Action 34)".
        //Unsupported feature: Property Insertion (Visible) on ""Sales Taxes Collected"(Action 1480116)".
        //Unsupported feature: Property Modification (Name) on "Items(Action 11)".
        modify("Sales Tax Details")
        {
            Visible = false;
        }
        modify("Sales Tax Groups")
        {
            Visible = false;
        }
        modify("Sales Tax Jurisdictions")
        {
            Visible = false;
        }
        modify("Sales Tax Areas")
        {
            Visible = false;
        }
        modify("Sales Tax Detail by Area")
        {
            Visible = false;
        }
        modify(Budgets)
        {
            Visible = false;
        }
        modify("Fixed Assets")
        {
            Visible = false;
        }
        modify(Action17)
        {
            Visible = false;
        }
        modify(Insurance)
        {
            Visible = false;
        }
        modify("Fixed Assets G/L Journals")
        {
            Visible = false;
        }
        modify("Fixed Assets Journals")
        {
            Visible = false;
        }
        modify("Fixed Assets Reclass. Journals")
        {
            Visible = false;
        }
        modify("Insurance Journals")
        {
            Visible = false;
        }
        modify("<Action3>")
        {
            Visible = false;
        }
        modify("Recurring Fixed Asset Journals")
        {
            Visible = false;
        }
        addafter("Account Balances by GIFI Code")
        {
            action("Bank Account -Check Details - Vendor")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Account -Check Details - Vendor';
                RunObject = Report "Bank Acct - Check Details - V";
            }
        }
        addafter("Bank Account - Reconcile")
        {
            action("<Action1240080011>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Point of Sale with BOM';
            //BCUpgrade DRS    RunObject = Report "Point of Sales with BOM";
            }
            action("<Action1000000002>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Outside Sales Commission';
                RunObject = Report "Outside Sales Commission";
            }
            action("<Action1000000003>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inside Sales Commission';
                RunObject = Report "Inside Sales Commission";
            }
            action("<Action1240070008>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Commission Schedule-In House';
                RunObject = Report "Commission Schedule - In House";
            }
            action("Commission Schedule-Outside")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Commission Schedule-Outside';
                RunObject = Report "Commission Schedule - Outside";
            }
            action("<Action1240070004>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Research Commissions';
                RunObject = Report "Research Commissions";
            }
            action("<Action1240070014>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Salesperson Sales and Profit by Period';
                RunObject = Report "Sales and Profit by Period";
            }
            action("<Action1240070015>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Salesperson YTD Booking, Sales and Profit';
                RunObject = Report "Salesprsn YTDBook Sales Profit";
            }
            action("Salesperson QTR Booking, Sales and Profit")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Salesperson QTR Booking, Sales and Profit';
                RunObject = Report "Salesprsn QTRBook Sales Profit";
            }
            action("Company Sales and Profit YTD")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Company Sales and Profit YTD';
                RunObject = Report "Sales and Profit YTD";
            }
            action("Company Sales and Profit YTD w/Weekly")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Company Sales and Profit YTD w/Weekly';
                RunObject = Report "Sales and Profit YTD w/Weekly";
            }
            action("Salesperson Bookings by Quarter")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Salesperson Bookings by Quarter';
                RunObject = Report "SalespersonBookings By Quarter";
            }
            action("<Action1240070009>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'SalesPerson YTD Bookings';
                RunObject = Report "Salesperson YTD Bookings";
            }
            action("<Action1240070011>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Company Bookings by Quarter';
                RunObject = Report "Company Bookings By Quarter";
            }
            action("<Action1240070012>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Company Bookings by Year';
                RunObject = Report "Company Bookings By Year";
            }
            action("Profit Margin")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Profit Margin';
                RunObject = Report "Profit Margin";
            }
            action("<Action1240070018>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Breakdown by Inventory Post Grp';
                RunObject = Report "Sales Breakdown";
            }
            action("<Action1000000025>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer E-mail Database';
                RunObject = Report "Customer E-mail Database";
            }
        }
        addafter("VAT Statements")
        {
            action("Darrah Tax Details")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Darrah Tax Details';
                RunObject = Report "Tax Detail";
            }
            action("<Action1240070002>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Tax Detail-Tax Liable Split';
                RunObject = Report "Tax Detail-Tax Liable Split";
            }
            action("<Action1240070003>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Tax Detail-Tax Area Code';
                RunObject = Report "Tax Detail-Tax Area Code";
            }
        }
        addafter("Inventory Valuation")
        {
            action("Inventory Val. by Gen. Prod.")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inventory Val. by Gen. Prod.';
                RunObject = Report "Inventory Valuation-GenProd";
            }
        }
        addafter("Item Turnover")
        {
            action("Promised Date Performance")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Promised Date Performance';
                Image = "Report";
                RunObject = Report "Promised Date Performance";
            }
            action("<Action1240070007>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Promised Date Perform. by Item';
                Image = "Report";
                RunObject = Report "Promised Date Perform. by Item";
            }
            action("Vendor Delivery Performance")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Vendor Delivery Performance';
                Image = "Report";
                RunObject = Report "Vendor Delivery Performance";
            }
            separator(Action1000000030)
            {
            }
            action("Point of Sales with BOM")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Point of Sales with BOM';
                Image = "Report";
            //BCUpgrade DRS      RunObject = Report "Point of Sales with BOM";
            }
            action("Inside Sales Commission")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inside Sales Commission';
                Image = "Report";
                RunObject = Report "Inside Sales Commission";
            }
            action(Action1000000057)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Profit Margin';
                Image = "Report";
                RunObject = Report "Profit Margin";
            }
            action("Cert. of Insurance Status")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cert. of Insurance Status';
                Image = "Report";
                RunObject = Report "Cert. of Insurance Status";
            }
            action("Bank Acct - Check Details")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Acct - Check Details';
                Image = "Report";
                RunObject = Report "Bank Acct - Check Details - V";
            }
            action("Tax Detail")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Tax Detail';
                Image = "Report";
                RunObject = Report "Tax Detail";
            }
        }
        addafter(Action2)
        {
            action(Items2)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Items';
                RunObject = Page "Item List";
            }
        }
        addafter(Vendors)
        {
            action("Special Vendors")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Special Vendors';
            //BCUpgrade DRS Page is missing from conversion   RunObject = Page "Special Vendor List";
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
        }
        addfirst(Sections)
        {
            group("<Action1100768000>")
            {
                Caption = 'Financials';
                Image = Calculator;

                action("<Action1100768001>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Chart of Accounts';
                    RunObject = Page "Chart of Accounts";
                }
                action("<Action1100768026>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Gen. Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const(General), Recurring=const(false));
                }
                action("<Action1100768029>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Account Schedules';
                    RunObject = Page "Account Schedule Names";
                }
                action("<Action1100768003>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Analysis Views';
                    RunObject = Page "Analysis View List";
                }
                action("<Action1100768006>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bank Accounts';
                    RunObject = Page "Bank Account List";
                }
                action("<Action1100768027>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cash Receipt Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const("Cash Receipts"), Recurring=const(false));
                }
                action("<Action1100768028>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Payment Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const(Payments), Recurring=const(false));
                }
                action("<Action1100768171>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bank Acct Reconciliations';
                    RunObject = Page "Bank Acc. Reconciliation List";
                }
                action("<Action1100768031>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Approval Entries';
                    RunObject = Page "Approval Entries";
                }
                action("<Action1100768063>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Approval Request Entries';
                    RunObject = Page "Approval Request Entries";
                }
                action("<Action1100768009>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("<Action1100768011>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("<Action1100768025>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                action("<Action1100768002>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action("<Action1100768004>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("<Action1100768022>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Purchase Credit Memos';
                    RunObject = Page "Purchase Credit Memos";
                }
                action("<Action1100768008>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Items';
                    RunObject = Page "Item List";
                }
            }
        }
        addafter("Posted Sales Invoices")
        {
        }
        addafter("Posted Sales Credit Memos")
        {
        }
        addafter("Posted Purchase Invoices")
        {
        }
        addafter("Posted Purchase Credit Memos")
        {
        }
        addafter("Navi&gate")
        {
            action("<Action1240070000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales-CM Snapshot';
                RunObject = Page "Sales and Credit Memo Snapshot";
            }
            action("<Action1240070001>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Export Catalog List';
                Description = 'Export Catalog List';
                RunObject = Page "Catalog List";
            }
        }
    }
}
