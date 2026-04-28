codeunit 50002 ICPContactHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Contact", 'OnAfterValidateEvent', 'Salesperson Code', false, False)]
    local procedure onAfterContactSalespersonCodeValidate(var Rec: Record "Contact"; var xRec: Record "Contact"; CurrFieldNo: Integer)
    var
        DEText002: label 'This change is not allowed.  Salesperson change should be done on the Company Contact.';
    begin
        //DE45
        IF CurrFieldNo <> 0 THEN IF Rec.Type = Rec.Type::Person THEN ERROR(DEText002);
    end;
    [EventSubscriber(ObjectType::Page, Page::"Contact Card", 'OnAfterEnableFields', '', false, False)]
    local procedure Contact_Card_OnAfterEnableFields(var CompanyGroupEnabled: Boolean; var PersonGroupEnabled: Boolean; var CurrencyCodeEnable: Boolean; var VATRegistrationNoEnable: Boolean; var CompanyNameEnable: Boolean; var OrganizationalLevelCodeEnable: Boolean)
    var
    begin
    //DE start
    // DRS CompanyNo no longer exists CompanyNoEnable := Type = Type::Person;
    //DE stop
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Customer Templ. Mgt.", 'OnBeforeSelectCustomerTemplateFromContact', '', true, true)]
    local procedure "Customer Templ. Mgt._OnBeforeSelectCustomerTemplateFromContact"(var CustomerTempl: Record "Customer Templ."; Contact: Record "Contact")
    var
        UserSetup: Record "User Setup";
        DEText001: label 'You are not allowed to perform this action.  Please contact an administrator.';
    begin
        //DE26 START
        IF UserSetup.GET(USERID)THEN BEGIN
            IF NOT UserSetup."CRM-Add Cust or Vend" THEN ERROR(DEText001);
        END
        ELSE
            ERROR(DEText001);
    //DE26 FINISH
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Vendor Templ. Mgt.", 'OnBeforeSelectVendorTemplateFromContact', '', true, true)]
    local procedure "Vendor Templ. Mgt._OnBeforeSelectVendorTemplateFromContact"(var VendorTempl: Record "Vendor Templ."; Contact: Record "Contact")
    var
        UserSetup: Record "User Setup";
        DEText001: label 'You are not allowed to perform this action.  Please contact an administrator.';
    begin
        //DE26 START
        IF UserSetup.GET(USERID)THEN BEGIN
            IF NOT UserSetup."CRM-Add Cust or Vend" THEN ERROR(DEText001);
        END
        ELSE
            ERROR(DEText001);
    //DE26 FINISH
    end;
}
