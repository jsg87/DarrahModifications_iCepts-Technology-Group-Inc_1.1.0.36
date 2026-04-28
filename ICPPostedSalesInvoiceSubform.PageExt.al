PageExtension 50139 ICPPostedSalesInvoiceSubform extends "Posted Sales Invoice Subform"
{
    layout
    {
        modify(Type)
        {
            Editable = false;
        }
        modify(FilteredTypeField)
        {
            Editable = false;
        }
        modify("No.")
        {
            Editable = false;
        }
        modify("Item Reference No.")
        {
            Editable = false;
        }
        modify("IC Partner Code")
        {
            Editable = false;
        }
        modify("Variant Code")
        {
            Editable = false;
        }
        modify("Return Reason Code")
        {
            Editable = false;
        }
        modify("Package Tracking No.")
        {
            Editable = false;
        }
        modify(Quantity)
        {
            Editable = false;
        }
        modify("Unit of Measure Code")
        {
            Editable = false;
        }
        modify("Unit of Measure")
        {
            Editable = false;
        }
        modify("Unit Cost (LCY)")
        {
            Editable = false;
        }
        modify("Unit Price")
        {
            Editable = false;
        }
        modify("Tax Liable")
        {
            Editable = false;
        }
        modify("Tax Area Code")
        {
            Editable = false;
        }
        modify("Tax Group Code")
        {
            Editable = false;
        }
        modify("Line Discount %")
        {
            Editable = false;
        }
        modify("Line Amount")
        {
            Editable = false;
        }
        modify("Amount Including VAT")
        {
            Editable = false;
        }
        modify("Line Discount Amount")
        {
            Editable = false;
        }
        modify("Allow Invoice Disc.")
        {
            Editable = false;
        }
        modify("Job No.")
        {
            Editable = false;
        }
        modify("Job Task No.")
        {
            Editable = false;
        }
        modify("Job Contract Entry No.")
        {
            Editable = false;
        }
        modify("Appl.-to Item Entry")
        {
            Editable = false;
        }
        modify("Deferral Code")
        {
            Editable = false;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Editable = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Editable = false;
        }
        //Unsupported feature: Property Deletion (Visible) on ""Job No."(Control 40)".
        addafter(Description)
        {
            field("Print Comment on Invoice"; Rec."Print Comment on Invoice")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Appl.-to Item Entry")
        {
            field("Salesperson 1 Code"; Rec."Salesperson 1 Code")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit2;
            }
            field("Salesperson 1 Comm."; Rec."Salesperson 1 Comm.")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit;
            }
            field("Salesperson 2 Code"; Rec."Salesperson 2 Code")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit2;
            }
            field("Salesperson 2 Comm."; Rec."Salesperson 2 Comm.")
            {
                ApplicationArea = Basic, Suite;
                Editable = AllowEdit;
            }
        }
        moveafter("Package Tracking No."; "Job No.")
        moveafter("Tax Group Code"; "Line Amount")
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //DE3
        AllowEdit:=FALSE;
        AllowEdit2:=FALSE;
    end;
    trigger OnModifyRecord(): Boolean begin
        //DE3
        PostedSalesInvEdit(Rec);
        EXIT(FALSE);
    //end DE3
    end;
    trigger OnOpenPage()
    begin
        //DE3
        UserCheck;
    end;
    var AllowEdit: Boolean;
    AllowEdit2: Boolean;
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
    PROCEDURE PostedSalesInvEdit(VAR SalesInvLine: Record "Sales Invoice Line");
    VAR
        SalesInvLineT: Record "Sales Invoice Line";
        UserSetup: Record "User Setup";
        RecRef: RecordRef;
        xRecRef: RecordRef;
        ValueEntry: Record "Value Entry";
        ValueEntryT: Record "Value Entry";
        ChangeLogMgt: Codeunit "Change Log Management";
    BEGIN
        SalesInvLineT:=SalesInvLine;
        SalesInvLineT.LOCKTABLE;
        SalesInvLineT.FIND;
        xRecRef.GETTABLE(SalesInvLineT);
        IF UserSetup.GET(USERID)THEN BEGIN
            IF UserSetup."Edit Posted Salesperson(s)" THEN BEGIN
                SalesInvLineT."Salesperson 1 Code":=SalesInvLine."Salesperson 1 Code";
                SalesInvLineT."Salesperson 2 Code":=SalesInvLine."Salesperson 2 Code";
                SalesInvLineT."Salesperson 1 Comm.":=SalesInvLine."Salesperson 1 Comm.";
                SalesInvLineT."Salesperson 2 Comm.":=SalesInvLine."Salesperson 2 Comm.";
                SalesInvLineT."Print Comment on Invoice":=SalesInvLine."Print Comment on Invoice"; //DE17
                SalesInvLineT.MODIFY;
                //DE12.1 START
                ValueEntry.SETCURRENTKEY("Posting Date", "Salesperson 1 Code", "Salesperson 2 Code", "Document Type", "Document No.", "Document Line No.");
                ValueEntry.SETRANGE("Posting Date", SalesInvLine."Posting Date");
                ValueEntry.SETRANGE("Document No.", SalesInvLine."Document No.");
                ValueEntry.SETFILTER("Document Type", '%1', ValueEntry."Document Type"::"Sales Invoice");
                ValueEntry.SETRANGE("Document Line No.", SalesInvLine."Line No.");
                IF ValueEntry.FINDSET THEN REPEAT IF ValueEntryT.GET(ValueEntry."Entry No.")THEN BEGIN
                            ValueEntryT."Salesperson 1 Code":=SalesInvLine."Salesperson 1 Code";
                            ValueEntryT."Salesperson 2 Code":=SalesInvLine."Salesperson 2 Code";
                            ValueEntryT."Salesperson 1 Comm.":=SalesInvLine."Salesperson 1 Comm.";
                            ValueEntryT."Salesperson 2 Comm.":=SalesInvLine."Salesperson 2 Comm.";
                            ValueEntryT.MODIFY;
                        END;
                    UNTIL ValueEntry.NEXT = 0;
            //DE12.1 FINISH
            END
            ELSE //DE17 START
 IF(SalesInvLineT."Salesperson 1 Code" <> SalesInvLine."Salesperson 1 Code") OR (SalesInvLineT."Salesperson 2 Code" <> SalesInvLine."Salesperson 2 Code") OR (SalesInvLineT."Salesperson 1 Comm." <> SalesInvLine."Salesperson 1 Comm.") OR (SalesInvLineT."Salesperson 2 Comm." <> SalesInvLine."Salesperson 2 Comm.")THEN //DE17 FINISH
 ERROR('You do not have permission to change posted Commissions.')
                //DE17 START
                ELSE
                BEGIN
                    SalesInvLineT."Print Comment on Invoice":=SalesInvLine."Print Comment on Invoice"; //DE17
                    SalesInvLineT.MODIFY;
                END;
        //DE17 FINISH
        END;
    end;
}
