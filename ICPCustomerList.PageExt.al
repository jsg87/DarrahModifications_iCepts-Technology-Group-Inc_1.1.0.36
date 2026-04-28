PageExtension 50202 ICPCustomerList extends "Customer List"
{
    layout
    {
        //Unsupported feature: Property Modification (SourceExpr) on ""Phone No."(Control 6)".
        //Unsupported feature: Property Modification (Name) on ""Phone No."(Control 6)".
        //Unsupported feature: Property Modification (SourceExpr) on "Contact(Control 34)".
        //Unsupported feature: Property Modification (Name) on "Contact(Control 34)".
        addafter("Country/Region Code")
        {
            field("Main Contact"; Rec."Main Contact")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            field("Main Phone No."; Rec."Main Phone No.")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
        }
        addafter("Phone No.")
        {
            field("Fax No."; Rec."Fax No.")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
        }
        moveafter("Country/Region Code"; Contact)
    }
    actions
    {
        addafter("C&ontact")
        {
            action("<Action1000000000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Shipping Agents';
                RunObject = Page "Customer Shipping Agents";
                RunPageLink = "Customer No."=field("No."), "Ship-to Code"=const('');
            }
        }
        addafter(ApprovalEntries)
        {
            separator(Action1000000012)
            {
            }
            action(PopUpNoteEntry)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pop-Up Note Entry';
                Image = Note;
            }
        }
        addafter(CustomerLedgerEntries)
        {
            action("<Action1240070000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Ledger Entries &Descending';
                Image = CustomerLedger;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //FP  DE14
                    CustLedgerEntryT.SetCurrentkey("Customer No.", "Posting Date");
                    CustLedgerEntryT.SetRange("Customer No.", Rec."No.");
                    OK:=CustLedgerEntryT.Ascending(false);
                    if CustLedgerEntryT.FindFirst then Page.Run(Page::"Customer Ledger Entries", CustLedgerEntryT);
                end;
            }
        }
        addafter(ShipToAddresses)
        {
            action("Customer Shipping Label")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Shipping Label';
                RunObject = Page "Customer Shipping Label";
                RunPageLink = "Customer No."=field("No.");
            }
        }
        addafter("Service &Items")
        {
            action("<Action1100768001>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer &Order Status';
                Image = StatisticsDocument;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Customer Order Status";
                RunPageLink = "No."=field("No.");
                ToolTip = 'View the status of open orders for this customer';
            }
            group("&Jobs")
            {
                Caption = '&Jobs';

                action("Customer Job List")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Customer''s Jobs';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("Bill-to Customer Job List")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bill-to''s Jobs';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("Create New Job")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Create &New Job';
                    Image = Insert;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("View Customer Specific Items")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'View Customer Specific &Items';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("View Customer Specific Resources")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'View Customer Specific &Resources';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
            }
        }
        addfirst(SalesReports)
        {
            action("Customer Credit Status")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Credit Status';
                Image = "Report";
                Promoted = false;
                RunObject = Report "Customer Credit Status";
            }
        }
    }
    var CustLedgerEntryT: Record "Cust. Ledger Entry";
    OK: Boolean;
}
