PageExtension 50118 ICPPurchaseOrder extends "Purchase Order"
{
    layout
    {
        modify("Buy-from Vendor No.")
        {
            ShowMandatory = true;
        }
        modify("Buy-from Vendor Name")
        {
            Enabled = false;
            Editable = AllowEdit;
        }
        modify("Buy-from Address")
        {
            Editable = AllowEdit;
        }
        modify("Buy-from Address 2")
        {
            Editable = AllowEdit;
        }
        modify("Buy-from City")
        {
            Editable = AllowEdit;
        }
        modify("Buy-from County")
        {
            Editable = AllowEdit;
        }
        modify("Buy-from Post Code")
        {
            Editable = AllowEdit;
        }
        modify("Buy-from Contact No.")
        {
            Editable = AllowEdit;
        }
        modify("Buy-from Contact")
        {
            Editable = AllowEdit;
        }
        modify("Document Date")
        {
            Editable = AllowEdit;
        }
        modify("Purchaser Code")
        {
            Editable = AllowEdit;
        }
        modify("Tax Liable")
        {
            Editable = AllowEdit;
        }
        modify("Tax Area Code")
        {
            Editable = AllowEdit;
        }
        modify("Tax Exemption No.")
        {
            Editable = false;
        }
        modify("Provincial Tax Area Code")
        {
            Editable = false;
        }
        modify("Pay-to Name")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to Address")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to Address 2")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to City")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to County")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to Post Code")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to Contact No.")
        {
            Editable = AllowEdit;
        }
        modify("Pay-to Contact")
        {
            Editable = AllowEdit;
        }
        modify("Assigned User ID")
        {
            Visible = false;
        }
        addafter("Posting Description")
        {
            field("Receiver Comment"; Rec."Receiver Comment")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Receiver Comment';
            }
        }
        addafter("Purchaser Code")
        {
            field("Minimum Order Amt."; Rec."Minimum Order Amt.")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Minimum Order Amount for Order';
            }
        }
        addafter("Responsibility Center")
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'User Id on Insert';
            }
        }
        addafter(Control1903326807)
        {
            part("Item Compliance"; "Compliance Factbox")
            {
                ApplicationArea = Basic, Suite;
                Editable = false;
                //BCUpgrade  DRS   Provider = "60";
                SubPageLink = "Item No."=field("No.");
            }
        }
        moveafter("Buy-from Vendor No."; "Buy-from Contact No.")
        moveafter("Buy-from Contact"; "No. of Archived Versions")
        moveafter("Posting Description"; "Posting Date")
        moveafter("Posting Date"; "Order Date")
        moveafter("Due Date"; "Quote No.")
        moveafter("Vendor Invoice No."; "Order Address Code")
    }
    actions
    {
        addafter(Vendor)
        {
        }
        moveafter("O&rder"; Statistics)
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        AllowEdit:=FALSE; //DE
    end;
    trigger OnOpenPage()
    begin
        UserCheck(); //DE
    end;
    var AttachmentFileNames: array[100]of Text[260];
    AllowEdit: Boolean;
    procedure UserCheck()
    var
        UserSetup: Record "User Setup";
    begin
        AllowEdit:=false;
        if UserSetup.get(userid)then if UserSetup."Edit Posted Salesperson(s)" then AllowEdit:=true;
    end;
}
