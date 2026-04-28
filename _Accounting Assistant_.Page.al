Page 50002 "Accounting Assistant"
{
    // //DE7  Adjusted the Actions Menu - removed Several choices
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                part(Control1902304208; "Account Manager Activities")
                {
                    ApplicationArea = Basic, Suite;
                }
                systempart(Control1901420308; Outlook)
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Control1900724708)
            {
                part(Control1907692008; "My Customers")
                {
                    ApplicationArea = Basic, Suite;
                }
                part(Control1902476008; "My Vendors")
                {
                    ApplicationArea = Basic, Suite;
                }
                part(Control1903012608; "Copy Profile")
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
            action("&G/L Trial Balance")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&G/L Trial Balance';
                RunObject = Report "Trial Balance";
            }
            action("Chart of Accounts")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Chart of Accounts';
                RunObject = Report "Chart of Accounts";
            }
            action("&Bank Detail Trial Balance")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Bank Detail Trial Balance';
                RunObject = Report "Bank Acc. - Detail Trial Bal.";
            }
            action("Account Schedule Layout")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Account Schedule Layout';
                RunObject = Report "Account Schedule Layout";
            }
            /* BCUpgrade DRS  
             action("&Account Schedule")
              {
                  ApplicationArea = Basic,Suite;
                  Caption = '&Account Schedule';
                  RunObject = Report UnknownReport10028;
              }
              action("Account Schedule, Landscape")
              {
                  ApplicationArea = Basic,Suite;
                  Caption = 'Account Schedule, Landscape';
                  RunObject = Report UnknownReport10029;
              } */
            action("Account Balances by GIFI Code")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Account Balances by GIFI Code';
                RunObject = Report "Account Balances by GIFI Code";
            }
            action(Budget)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Budget';
                RunObject = Report Budget;
            }
            action("Trial Bala&nce/Budget")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Bala&nce/Budget';
                RunObject = Report "Trial Balance/Budget";
            }
            action("Trial Bala&nce, Spread Periods")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Bala&nce, Spread Periods';
                RunObject = Report "Trial Balance, Spread Periods";
            }
            action("Trial Balance, per Global Dim.")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Balance, per Global Dim.';
                RunObject = Report "Trial Balance, per Global Dim.";
            }
            action("Trial Balance, Spread G. Dim.")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Balance, Spread G. Dim.';
                RunObject = Report "Trial Balance, Spread G. Dim.";
            }
            action("Trial Balance Detail/Summary")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Trial Balance Detail/Summary';
                RunObject = Report "Trial Balance Detail/Summary";
            }
            action("&Fiscal Year Balance")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Fiscal Year Balance';
                RunObject = Report "Fiscal Year Balance";
            }
            action("Balance Comp. - Prev. Y&ear")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance Comp. - Prev. Y&ear';
                RunObject = Report "Balance Comp. - Prev. Year";
            }
            action("&Closing Trial Balance")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Closing Trial Balance';
                RunObject = Report "Closing Trial Balance";
            }
            action("Consol. Trial Balance")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Consol. Trial Balance';
                RunObject = Report "Consolidated Trial Balance";
            }
            separator(Action49)
            {
            }
            action("Aged Accounts &Receivable")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Aged Accounts &Receivable';
                RunObject = Report "Aged Accounts Receivable NA";
            }
            action("Aged Accounts Pa&yable")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Aged Accounts Pa&yable';
                RunObject = Report "Aged Accounts Payable NA";
            }
            /* BCUpgrade to V25 Reports removed DRS 10/2/24 
              action("<Action1000000003>")
              {
                  ApplicationArea = Basic, Suite;
                  Caption = 'Purchase Invoice Nos.';
                  RunObject = Report "Purchase Invoice Nos.";
              }
              action("<Action1000000005>")
              {
                  ApplicationArea = Basic, Suite;
                  Caption = 'Purchase Credit Memo Nos.';
                  RunObject = Report "Purchase Credit Memo Nos.";
              }
   */
            action("Projected Cash Receipts")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Projected Cash Receipts';
                RunObject = Report "Projected Cash Receipts";
            }
            action("Cash Requirem. by Due Date")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cash Requirem. by Due Date';
                RunObject = Report "Cash Requirements by Due Date";
            }
            action("Projected Cash Payments")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Projected Cash Payments';
                RunObject = Report "Projected Cash Payments";
            }
            action("Reconcile Cust. and Vend. Accs")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Reconcile Cust. and Vend. Accs';
                RunObject = Report "Reconcile Cust. and Vend. Accs";
            }
            action("<Action1400014>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Daily Sales Invoicing Report';
                RunObject = Report "Daily Invoicing Report";
            }
            /*  BCUpgrade to V25 Report Removed 10/2/24 DRS
             action("<Action1000000002>")
              {
                  ApplicationArea = Basic, Suite;
                  Caption = 'Daily Purchase Posting Report';
                  RunObject = Report "Purchase Invoice Nos.";
              } */
            action("Bank Account - Reconcile")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Account - Reconcile';
                RunObject = Report "Bank Account - Reconcile";
            }
            separator(Action53)
            {
            }
            separator(Action1480110)
            {
            Caption = 'Sales Tax';
            IsHeader = true;
            }
            action("Sales Tax Details")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Tax Details';
                RunObject = Report "Sales Tax Detail List";
            }
            action("Sales Tax Groups")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Tax Groups';
                RunObject = Report "Sales Tax Group List";
            }
            action("Sales Tax Jurisdictios")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Tax Jurisdictios';
                RunObject = Report "Sales Tax Jurisdiction List";
            }
            action("Sales Tax Areas")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Tax Areas';
                RunObject = Report "Sales Tax Area List";
            }
            action("Sales Tax Detail by Area")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Tax Detail by Area';
                RunObject = Report "Sales Tax Detail by Area";
            }
            action("Sales Taxes Collected")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Taxes Collected';
                RunObject = Report "Sales Taxes Collected";
            }
            action("Tax Statement")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Tax Statement';
                RunObject = Report "VAT Statement";
            }
            separator(Action1400022)
            {
            }
            action("Outstanding Purch. Order Aging")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Outstanding Purch. Order Aging';
                RunObject = Report "Outstanding Purch. Order Aging";
            }
            action("Inventory Valuation")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inventory Valuation';
                RunObject = Report "Inventory Valuation";
            }
            action("Item Turnover")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Item Turnover';
                RunObject = Report "Item Turnover";
            }
            separator(Action1000000016)
            {
            }
            action("Point of Sales with BOM")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Point of Sales with BOM';
                Image = "Report";
            //BCUpgrade DRS     RunObject = Report "Point of Sales with BOM";
            }
            action("Inside Sales Commission")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Inside Sales Commission';
                Image = "Report";
                RunObject = Report "Inside Sales Commission";
            }
            action("Profit Margin")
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
        area(embedding)
        {
            action(Action2)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Chart of Accounts';
                RunObject = Page "Chart of Accounts";
            }
            action(Vendors)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
            }
            action(Balance)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Vendor List";
                RunPageView = where("Balance (LCY)"=filter(<>0));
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
            action("Purchase Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action("Purchase Invoices")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action("<Action1000000000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
            }
            action("<Action1100768022>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Credit Memos';
                RunObject = Page "Purchase Credit Memos";
            }
            action(Action13)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = where("Balance (LCY)"=filter(<>0));
            }
            action("Sales Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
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
            action("<Action51>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
            }
            action("<Action1400018>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Deposit';
                Image = Document;
                RunObject = Page "Bank Deposits";
            }
        }
        area(sections)
        {
            group(Journals)
            {
                Caption = 'Journals';
                Image = Journals;

                action("Purchase Journals")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Purchase Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const(Purchases), Recurring=const(false));
                }
                action("Sales Journals")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const(Sales), Recurring=const(false));
                }
                action("Cash Receipt Journals")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cash Receipt Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const("Cash Receipts"), Recurring=const(false));
                }
                action("Payment Journals")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Payment Journals';
                    Image = Journals;
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type"=const(Payments), Recurring=const(false));
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;

                action("Posted Sales Invoices")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("<Action11>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("<Action139>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Credit Memos")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
                action("<Action1400016>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Deposits';
                    RunObject = Page "Posted Deposit List";
                }
                action("Issued Reminders")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Issued Reminders';
                    RunObject = Page "Issued Reminder List";
                }
                action("Issued Fin. Charge Memos")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Issued Fin. Charge Memos';
                    RunObject = Page "Issued Fin. Charge Memo List";
                }
            }
        }
        area(processing)
        {
            separator(Action64)
            {
            Caption = 'New';
            IsHeader = true;
            }
            action("<Action65>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Credit Memos';
                Image = CreditMemo;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Credit Memo";
                RunPageMode = Create;
            }
            action("<Action66>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'P&urchase Credit Memo';
                Image = CreditMemo;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Purchase Credit Memo";
                RunPageMode = Create;
            }
            separator(Action67)
            {
            Caption = 'Tasks';
            IsHeader = true;
            }
            action("Cas&h Receipt Journal")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cas&h Receipt Journal';
                Image = CashReceiptJournal;
                RunObject = Page "Cash Receipt Journal";
            }
            action("Pa&yment Journal")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pa&yment Journal';
                Image = PaymentJournal;
                RunObject = Page "Payment Journal";
            }
            separator(Action73)
            {
            }
            action("C&reate Reminders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'C&reate Reminders';
                Ellipsis = true;
                Image = CreateReminders;
                RunObject = Report "Create Reminders";
            }
            action("Create Finance Charge &Memos")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Create Finance Charge &Memos';
                Ellipsis = true;
                Image = CreateFinanceChargememo;
                RunObject = Report "Create Finance Charge Memos";
            }
            separator(Action89)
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
        }
    }
}
