PageExtension 50138 ICPPostedSalesInvoice extends "Posted Sales Invoice"
{
    layout
    {
        modify("Salesperson Code")
        {
            Editable = AllowEdit;
        }
        addafter("Salesperson Code")
        {
            field("Salesperson 2"; Rec."Salesperson 2")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit2;
            }
        }
        addafter("Responsibility Center")
        {
            field("Web Site Order"; Rec."Web Site Order")
            {
                ApplicationArea = Basic, Suite;
                Editable = false;
            }
            field(ITAR; Rec.ITAR)
            {
                ApplicationArea = Basic, Suite;
                Editable = false;
            }
        }
        addafter("Shipping Details")
        {
            field("Cust. Shipping Acct. No."; Rec."Cust. Shipping Acct. No.")
            {
                ApplicationArea = Basic, Suite;
                Editable = false;
            }
        }
        modify(Control1900383207) //Links
        {
            visible = true;
        }
    }
    trigger OnModifyRecord(): Boolean begin
        //DE begin
        PostedSalesInvHeaderEdit(Rec);
        EXIT(FALSE);
    //DE end   
    end;
    trigger OnOpenPage()
    Begin
        UserCheck();
    End;
    var AllowEdit: Boolean;
    AllowEdit2: Boolean;
    AttachmentFileNames: array[100]of Text[260];
    procedure UserCheck()
    var
        UserSetup: Record "User Setup";
    begin
        //DE3
        if UserSetup.Get(UserId)then begin
            if UserSetup."Edit Posted Salesperson(s)" then begin
                AllowEdit:=true;
                AllowEdit2:=true;
            end
            else
            begin
                AllowEdit:=false;
                AllowEdit2:=false;
            end;
        end
        else
        begin
            AllowEdit:=false;
            AllowEdit2:=false;
        end;
    end;
    PROCEDURE PostedSalesInvHeaderEdit(VAR pSalesInvoiceHeader: Record "Sales Invoice Header");
    VAR
        SalesInvoiceHeader: Record "Sales Invoice Header";
        UserSetup: Record "User Setup";
        ChangeLogMgt: Codeunit "Change Log Management";
        RecRef: RecordRef;
        xRecRef: RecordRef;
    BEGIN
        SalesInvoiceHeader:=pSalesInvoiceHeader;
        SalesInvoiceHeader.LOCKTABLE();
        SalesInvoiceHeader.FIND();
        xRecRef.GETTABLE(SalesInvoiceHeader);
        IF UserSetup.GET(USERID)THEN IF UserSetup."Edit Posted Salesperson(s)" THEN BEGIN
                SalesInvoiceHeader."Salesperson Code":=pSalesInvoiceHeader."Salesperson Code";
                SalesInvoiceHeader."Salesperson 2":=pSalesInvoiceHeader."Salesperson 2";
                SalesInvoiceHeader."Salesperson 1 Comm.":=pSalesInvoiceHeader."Salesperson 1 Comm.";
                SalesInvoiceHeader."Salesperson 2 Comm.":=pSalesInvoiceHeader."Salesperson 2 Comm.";
                SalesInvoiceHeader.MODIFY();
            END
            ELSE
                ERROR('You do not have permission to change posted Commissions.');
        pSalesInvoiceHeader:=SalesInvoiceHeader;
        RecRef.GETTABLE(SalesInvoiceHeader);
        ChangeLogMgt.LogModification(RecRef);
    END;
}
