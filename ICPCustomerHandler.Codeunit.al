codeunit 50006 ICPCustomerHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Customer", 'OnAfterValidateEvent', 'Blocked', false, False)]
    local procedure onAfterCustomerBlockedValidate(var Rec: Record "Customer"; var xRec: Record "Customer"; CurrFieldNo: Integer)
    var
        SalesHeaderT: Record "Sales Header";
        DEText000: label 'Do you want to flag Sales Orders On Hold?';
    Begin
        //DE begin
        IF Rec.Blocked <> xRec.Blocked THEN //Shortterm Unblocking
 IF Rec.Blocked = "Customer Blocked"::" " THEN BEGIN //blank
                SalesHeaderT.SETRANGE("Document Type", SalesHeaderT."Document Type"::Order);
                SalesHeaderT.SETRANGE("Bill-to Customer No.", Rec."No.");
                IF SalesHeaderT.FINDSET()THEN IF SalesHeaderT.COUNT > 1 THEN IF CONFIRM(DEText000, FALSE)THEN REPEAT SalesHeaderT."On Hold":=COPYSTR(USERID, 1, 3);
                                SalesHeaderT.MODIFY();
                            UNTIL SalesHeaderT.NEXT() = 0
                        ELSE
                            REPEAT SalesHeaderT."On Hold":='';
                                SalesHeaderT.MODIFY();
                            UNTIL SalesHeaderT.NEXT() = 0;
            END;
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Customer", 'OnBeforeInsertEvent', '', false, False)]
    local procedure onBeforeCustomerInsert(var Rec: Record "Customer")
    Begin
        //DE start
        Rec."User Id on Insert":=Copystr(USERID, 1, 50);
        Rec."Established Date":=TODAY;
    end;
}
