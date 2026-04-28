PageExtension 50182 ICPContactCard extends "Contact Card"
{
    layout
    {
        addafter("Parental Consent Received")
        {
            field("<Title Code>"; Rec."Title Code")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Title Code';
                Enabled = CompanyNoEnable;
            }
            part(Comments; "Contact Addnl Comments")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Comments';
                SubPageLink = "Table Name"=const(Contact), "No."=field("No.");
            }
        }
        addafter("Fax No.")
        {
            field("Telex No."; Rec."Telex No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field(Page; Rec.Pager)
            {
                ApplicationArea = Basic, Suite;
            }
            field("Skype Address"; Rec."Skype Address")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Profile Questionnaire")
        {
            group(Industry)
            {
                Caption = 'Industry';

                field(Transit; Rec.Transit)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Locomotive; Rec.Locomotive)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Resistance Welding"; Rec."Resistance Welding")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Plating Rectifiers"; Rec."Plating Rectifiers")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Electro-coating Rectifiers"; Rec."Electro-coating Rectifiers")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Excitation; Rec.Excitation)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Rectifier Inverters"; Rec."Rectifier Inverters")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Mining; Rec.Mining)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("DC Drives"; Rec."DC Drives")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
        addafter(SalesQuotes)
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
            action("Sales Orders (Customer)")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Orders (Customer)';

                trigger OnAction()
                begin
                    Rec.ViewAllSalesDocsForCustomer(Rec."No.", 1); //DE43.2
                end;
            }
            action("Sales Invoice Lines (Customer)")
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
    var[InDataSet]
    CompanyNoEnable: Boolean;
    var "TitleCode Enable": Boolean;
    ContactDeet: Record Contact;
//BCUpgrade DRS - does appear doable
//Unsupported feature: Code Modification on "EnableFields(PROCEDURE 1)".
//procedure EnableFields();
//Parameters and return type have not been exported.
//>>>> ORIGINAL CODE:
//begin
/*
    CompanyGroupEnabled := Type = Type::Company;
    PersonGroupEnabled := Type = Type::Person;
    CurrencyCodeEnable := Type = Type::Company;
    VATRegistrationNoEnable := Type = Type::Company;
    CompanyNameEnable := Type = Type::Person;
    OrganizationalLevelCodeEnable := Type = Type::Person;
    */
//end;
//>>>> MODIFIED CODE:
//begin
/*
    #1..6

    //DE start
    CompanyNoEnable := Type = Type::Person;
    //DE stop
    */
//end;
}
