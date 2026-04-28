PageExtension 50112 ICPSalesOrder extends "Sales Order"
{
    layout
    {
        modify("No.")
        {
            trigger OnAfterValidate();
            begin
                //DE
                TestStatusOpenH();
            end;
        }
        modify("Sell-to Customer Name")
        {
            Editable = AllowEdit;
        }
        modify("Sell-to Address")
        {
            Editable = AllowEdit;
        }
        modify("Sell-to Address 2")
        {
            Editable = AllowEdit;
        }
        modify("Sell-to City")
        {
            Editable = AllowEdit;
        }
        modify("Sell-to County")
        {
            Editable = AllowEdit;
        }
        modify("Sell-to Post Code")
        {
            Editable = AllowEdit;
        }
        modify("Sell-to Contact No.")
        {
            //Unsupported feature: Property Modification (Level) on ""Sell-to Contact No."(Control 157)".
            Editable = AllowEdit;
        }
        //Unsupported feature: Property Insertion (Visible) on ""Document Date"(Control 45)".
        //Unsupported feature: Property Insertion (Visible) on ""Requested Delivery Date"(Control 135)".
        //Unsupported feature: Property Insertion (Visible) on ""Promised Delivery Date"(Control 137)".
        modify("Salesperson Code")
        {
            Editable = AllowEdit;
        }
        //Unsupported feature: Property Insertion (Visible) on ""Campaign No."(Control 1148)".
        //Unsupported feature: Property Insertion (Visible) on ""Opportunity No."(Control 245)".
        //Unsupported feature: Property Insertion (Visible) on ""Responsibility Center"(Control 124)".
        //Unsupported feature: Property Modification (Level) on ""Ship-to Contact"(Control 46)".
        modify("Bill-to Name")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to Address")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to Address 2")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to City")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to County")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to Post Code")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to Contact No.")
        {
            Editable = AllowEdit;
        }
        modify("Bill-to Contact")
        {
            Editable = AllowEdit;
        }
        modify("Shipment Date")
        {
            Visible = false;
        }
        //Unsupported feature: Property Modification (Level) on ""Location Code"(Control 94)".
        //Unsupported feature: Property Modification (Level) on ""Outbound Whse. Handling Time"(Control 141)".
        //Unsupported feature: Property Modification (Level) on ""Shipping Time"(Control 143)".
        //Unsupported feature: Property Modification (Level) on ""Late Order Shipping"(Control 145)".
        //Unsupported feature: Property Deletion (Editable) on ""Sell-to Contact"(Control 8)".
        addafter("Document Date")
        {
            field("Web Site Order"; Rec."Web Site Order")
            {
                ApplicationArea = Basic, Suite;
            }
            field(ITAR; Rec.ITAR)
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Salesperson Code")
        {
            field("Salesperson 2"; Rec."Salesperson 2")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit;
            }
        }
        addafter("Assigned User ID")
        {
            field("User Id on Make Order"; Rec."User Id on Make Order")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addlast(Control4)
        {
            field("Exception Ship Method Code"; Rec."Exception Ship Method Code")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Exception Ship Agent Code"; Rec."Exception Ship Agent Code")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Exception Cust .Ship Acct No."; Rec."Exception Cust .Ship Acct No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Exception Ship Agent Serv Code"; Rec."Exception Ship Agent Serv Code")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Exception Shipping Time"; Rec."Exception Shipping Time")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Shipping Agent Service Code")
        {
            field("Cust. Shipping Acct. No."; Rec."Cust. Shipping Acct. No.")
            {
                ApplicationArea = Basic, Suite;
                Importance = Additional;
            }
        }
        addfirst(Control82)
        {
            field("Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit;
                Importance = Promoted;

                trigger OnValidate()
                begin
                    BilltoCustomerNoOnAfterValidat;
                end;
            }
        }
        addafter("Bill-to Contact")
        {
            field("Salesperson 1 Comm."; Rec."Salesperson 1 Comm.")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit;
            }
            field("Salesperson 2 Comm."; Rec."Salesperson 2 Comm.")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit;
            }
        }
        addafter(Status) //Upgrade Job, task number 09
        {
            field("On Hold"; Rec."On Hold")
            {
                ApplicationArea = All;
                Importance = Additional;
                Editable = AllowEdit;
                ToolTip = 'Specifies the On Hold Status of the sales order.';
            }
        }
        moveafter("Sell-to Customer No."; "Sell-to Contact No.")
        moveafter(Control82; "Bill-to Contact No.")
    }
    actions
    {
        //Unsupported feature: Property Insertion (Visible) on ""In&vt. Put-away/Pick Lines"(Action 150)".
        //Unsupported feature: Property Insertion (Visible) on ""Whse. Shipment Lines"(Action 168)".
        //Unsupported feature: Property Insertion (Visible) on ""Create Inventor&y Put-away/Pick"(Action 148)".
        //Unsupported feature: Property Insertion (Visible) on ""Create &Whse. Shipment"(Action 149)".
        addafter(Customer)
        {
            action(CustomerNotes)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Notes';
                Image = Notes;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
        }
        addafter(PostAndNew)
        {
            action(PostAndPrint)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Post and Print';
                Ellipsis = true;
                Image = PostPrint;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
            }
        }
        addafter("Report Picking List by Order")
        {
            //rfm10403 SOasPickPack
            action(SOasPickPack)
            {
                ApplicationArea = Suite;
                Caption = 'SO as Pick/Pack';
                Image = Print;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                ToolTip = 'Print Picking/Packing List SO as Pick/Pack.';

                trigger OnAction()
                var
                    SalesHeaderT: Record "Sales Header";
                begin
                    SalesHeaderT:=Rec;
                    SalesHeaderT.SetRecFilter();
                    REPORT.RunModal(REPORT::"ICPSalesOrderAsPickPack", true, false, SalesHeaderT);
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        //DE
        UserCheck();
    end;
    local procedure TestStatusOpenH()
    begin
        //Accent begin
        Rec.TestField(Status, Rec.Status::Open);
    //Accent end
    end;
    procedure UserCheck()
    var
        UserSetup: Record "User Setup";
    begin
        //DE
        if UserSetup.Get(UserId)then if UserSetup."Edit Posted Salesperson(s)" then AllowEdit:=true
            else
                AllowEdit:=false
        else
            AllowEdit:=false;
    end;
    local procedure BilltoCustomerNoOnAfterValidat()
    begin
        CurrPage.Update();
    end;
    var AllowEdit: Boolean;
}
