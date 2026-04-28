PageExtension 50231 ICPPurchaseOrderList extends "Purchase Order List"
{
    layout
    {
        //Unsupported feature: Property Deletion (Visible) on "Status(Control 1102601003)".
        addafter("Assigned User ID")
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Amount Including VAT")
        {
            field("Receiver Comment"; Rec."Receiver Comment")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    actions
    {
        addafter("Create Inventor&y Put-away/Pick")
        {
            action("Delete Invalid Receipts")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Delete Invaid Receipts';

                trigger OnAction()
                begin
                    DeleteInvalidReceipts(Rec); //DE60       
                end;
            }
        }
    }
    local procedure DeleteInvalidReceipts(PurchaseOrderHeader: Record "Purchase Header")
    var
        UserSetup: Record "User Setup";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        ReceiptFound: Boolean;
        DE60Text001: Label 'You do not have permission to Delete Invalid Receipts. Please contact an Administrator';
        DE60Text002: Label 'Action Completed';
        DE60Text003: Label 'Invalid Receipt Not Found';
    begin
        //DE60 START
        IF not UserSetup.GET(USERID)THEN ERROR(DE60Text001)
        else IF not UserSetup."Delete Invalid Purch. Receipts" THEN ERROR(DE60Text001);
        ReceiptFound:=FALSE;
        PurchRcptHeader.SETRANGE("No.", '-1');
        IF PurchRcptHeader.FINDFIRST()THEN BEGIN
            ReceiptFound:=TRUE;
            PurchRcptHeader.DELETE();
        END;
        PurchRcptLine.SETRANGE("Document No.", '-1');
        IF PurchRcptLine.FINDFIRST()THEN BEGIN
            ReceiptFound:=TRUE;
            PurchRcptLine.DELETE();
        END;
        IF ReceiptFound THEN MESSAGE(DE60Text002)
        ELSE
            MESSAGE(DE60Text003);
    //DE60 FINISH
    end;
}
