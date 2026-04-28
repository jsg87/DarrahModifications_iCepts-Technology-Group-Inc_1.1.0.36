PageExtension 50184 ICPContactList extends "Contact List"
{
    layout
    {
        addafter("Parental Consent Received")
        {
            field("Title Code"; Rec."Title Code")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Title Code';
            }
            field(Transit; Rec.Transit)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field(Locomotive; Rec.Locomotive)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field("Resistance Welding"; Rec."Resistance Welding")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field("Plating Rectifiers"; Rec."Plating Rectifiers")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field("Electro-coating Rectifiers"; Rec."Electro-coating Rectifiers")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field(Excitation; Rec.Excitation)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field("Rectifier Inverters"; Rec."Rectifier Inverters")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field(Mining; Rec.Mining)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
            field("DC Drives"; Rec."DC Drives")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';
            }
        }
    }
    actions
    {
        addafter(ShowSalesQuotes)
        {
            action("<Action1240070002>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quotes (Salesperson)';

                trigger OnAction()
                begin
                    Rec.ViewAllSalesDocsForCustomer(Rec."No.", 0); //DE43.2
                end;
            }
            action("<Action1240070003>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Orders (Customer)';

                trigger OnAction()
                begin
                    Rec.ViewAllSalesDocsForCustomer(Rec."No.", 1); //DE43.2
                end;
            }
            action("<Action1240070004>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Invoice Lines (Customer)';

                trigger OnAction()
                begin
                    Rec.ViewAllPostedSalesInvsForCust(Rec."No."); //DE43.2
                end;
            }
            action("<Action1240070005>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Sales Invoices (Salesperson)';

                trigger OnAction()
                begin
                    Rec.ViewAllPostedSalesInvHdForCust(Rec."No."); //DE45
                end;
            }
            action("<Action1240070006>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Sales Credit Memos (Salesperson)';

                trigger OnAction()
                begin
                    Rec.ViewAllPostedSalesCMForCust(Rec."No."); //D345
                end;
            }
        }
    }
}
