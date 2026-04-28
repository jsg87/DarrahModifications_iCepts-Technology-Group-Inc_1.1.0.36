Codeunit 50028 "ICPCustCheckCrLimit"
{
    procedure SalesHeaderCheck(SalesHeader: Record "Sales Header"): Boolean;
    var
        CustCheckCreditLimit: Page "Check Credit Limit - DE";
        UserSetup: Record "User Setup";
        Customer: Record Customer;
        Reason: Text[80];
        CustComment: Record "Comment Line";
        LastLineNo: Integer;
        DEText001: Label 'Customer %1 has now been set Blocked = ALL.';
    begin
        IF CustCheckCreditLimit.SalesHeaderShowWarning(SalesHeader, Reason)THEN BEGIN
            IF UserSetup.GET(USERID)THEN BEGIN
                IF UserSetup."Bypass Credit Warning" THEN EXIT(FALSE)
                ELSE
                BEGIN
                    //Block Customer if can't bypass
                    IF Customer.GET(SalesHeader."Bill-to Customer No.")THEN BEGIN
                        EditCustIndirectly(Customer);
                        //Customer.Blocked := Customer.Blocked::Ship;
                        //Customer.MODIFY;
                        //Put reason in Customer Comments
                        CustComment.SETRANGE("Table Name", CustComment."Table Name"::Customer);
                        CustComment.SETRANGE("No.", Customer."No.");
                        IF CustComment.FINDLAST THEN LastLineNo:=CustComment."Line No."
                        ELSE
                            LastLineNo:=0;
                        CustComment.RESET;
                        CustComment.INIT;
                        CustComment."Table Name":=CustComment."Table Name"::Customer;
                        CustComment."No.":=Customer."No.";
                        CustComment."Line No.":=LastLineNo + 10000;
                        CustComment.Date:=WORKDATE;
                        CustComment.Comment:=Reason;
                        CustComment.INSERT;
                    END;
                END;
            END
            ELSE
            BEGIN
                //Block Customer if User not setup
                IF Customer.GET(SalesHeader."Bill-to Customer No.")THEN BEGIN
                    EditCustIndirectly(Customer);
                    //Customer.Blocked := Customer.Blocked::Ship;
                    //Customer.MODIFY;
                    //Put reason in Customer Comments
                    CustComment.SETRANGE("Table Name", CustComment."Table Name"::Customer);
                    CustComment.SETRANGE("No.", Customer."No.");
                    IF CustComment.FINDLAST THEN LastLineNo:=CustComment."Line No."
                    ELSE
                        LastLineNo:=0;
                    CustComment.RESET;
                    CustComment.INIT;
                    CustComment."Table Name":=CustComment."Table Name"::Customer;
                    CustComment."No.":=Customer."No.";
                    CustComment."Line No.":=LastLineNo + 10000;
                    CustComment.Date:=WORKDATE;
                    CustComment.Comment:=Reason;
                    CustComment.INSERT;
                END;
            END;
            COMMIT;
            EXIT(TRUE);
        END
        ELSE
            EXIT(FALSE);
    //end DE2
    end;
    PROCEDURE EditCustIndirectly(VAR CustT: Record Customer);
    VAR
        CustomerT: Record Customer;
        UserSetup: Record "User Setup";
        RecRef: RecordRef;
        xRecRef: RecordRef;
        ChangeLogMgt: Codeunit "Change Log Management";
    BEGIN
        //DE2
        CustomerT:=CustT;
        CustomerT.LOCKTABLE;
        CustomerT.FIND;
        xRecRef.GETTABLE(CustomerT);
        CustomerT.Blocked:=CustomerT.Blocked::Ship;
        CustomerT.MODIFY;
        CustT:=CustomerT;
        RecRef.GETTABLE(CustomerT);
        ChangeLogMgt.LogModification(RecRef);
    END;
}
