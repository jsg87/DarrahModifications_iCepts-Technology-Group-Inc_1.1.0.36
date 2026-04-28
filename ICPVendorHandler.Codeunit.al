codeunit 50013 ICPVendorHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Vendor", 'OnBeforeValidateEvent', 'Payment Terms Code', true, true)]
    local procedure "Vendor_OnBeforeValidateBlocked"(var Rec: Record "Vendor"; var xRec: Record "Vendor"; CurrFieldNo: Integer)
    var
        UserSetup: Record "User Setup";
        DEText001: label 'You do not have permission to change the Payment Terms Code.  Please contact an Administrator';
    begin
        //DE65 START
        IF(Rec."Payment Terms Code" <> xRec."Payment Terms Code")THEN IF UserSetup.GET(USERID)THEN IF NOT UserSetup."Allow Edit of Vendor Pay Terms" THEN ERROR(DEText001);
    //DE65 END    
    end;
    [EventSubscriber(ObjectType::Table, Database::"Vendor", 'OnBeforeInsertEvent', '', true, true)]
    local procedure "Vendor_OnBeforeInsert"(var Rec: Record "Vendor")
    begin
        //DE120811
        IF rec.GETFILTER("Special Vendor") <> '' THEN IF rec.GETRANGEMIN("Special Vendor") = rec.GETRANGEMAX("Special Vendor")THEN rec.VALIDATE("Special Vendor", rec.GETRANGEMIN("Special Vendor"));
        //end DE
        //DE begin
        rec."User Id on Insert":=USERID;
    //DE end
    end;
}
