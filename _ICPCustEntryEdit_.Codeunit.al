Codeunit 50029 "ICPCustEntryEdit"
{
    Permissions = TableData Customer=rm,
        TableData "Cust. Ledger Entry"=rm,
        TableData "Sales Invoice Header"=rm,
        TableData "Sales Invoice Line"=rm,
        TableData "Detailed Cust. Ledg. Entry"=rm,
        TableData "Value Entry"=rm;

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
        SalesInvLine:=SalesInvLineT;
        RecRef.GETTABLE(SalesInvLineT);
        ChangeLogMgt.LogModification(RecRef);
    END;
    PROCEDURE PostedSalesInvHeaderEdit(VAR SalesInvH: Record "Sales Invoice Header");
    VAR
        SalesInvHT: Record "Sales Invoice Header";
        UserSetup: Record "User Setup";
        RecRef: RecordRef;
        xRecRef: RecordRef;
        ChangeLogMgt: Codeunit "Change Log Management";
    BEGIN
        SalesInvHT:=SalesInvH;
        SalesInvHT.LOCKTABLE;
        SalesInvHT.FIND;
        xRecRef.GETTABLE(SalesInvHT);
        IF UserSetup.GET(USERID)THEN BEGIN
            IF UserSetup."Edit Posted Salesperson(s)" THEN BEGIN
                SalesInvHT."Salesperson Code":=SalesInvH."Salesperson Code";
                SalesInvHT."Salesperson 2":=SalesInvH."Salesperson 2";
                SalesInvHT."Salesperson 1 Comm.":=SalesInvH."Salesperson 1 Comm.";
                SalesInvHT."Salesperson 2 Comm.":=SalesInvH."Salesperson 2 Comm.";
                SalesInvHT.MODIFY;
            END
            ELSE
                ERROR('You do not have permission to change posted Commissions.');
        END;
        SalesInvH:=SalesInvHT;
        RecRef.GETTABLE(SalesInvHT);
        ChangeLogMgt.LogModification(RecRef);
    END;
}
