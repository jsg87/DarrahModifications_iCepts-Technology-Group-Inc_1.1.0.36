codeunit 50011 ICPGenJournalLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterAccountNoOnValidateGetGLBalAccount', '', true, true)]
    local procedure "Gen. Journal Line_OnAfterAccountNoOnValidateGetGLBalAccount"(var GenJournalLine: Record "Gen. Journal Line"; var GLAccount: Record "G/L Account"; CallingFieldNo: Integer)
    begin
        GenJournalLine."Account Name":=Copystr(GLAccount.Name, 1, 50);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterAccountNoOnValidateGetCustomerBalAccount', '', true, true)]
    local procedure "Gen. Journal Line_OnAfterAccountNoOnValidateGetCustomerBalAccount"(var GenJournalLine: Record "Gen. Journal Line"; var Customer: Record Customer; CallingFieldNo: Integer)
    begin
        GenJournalLine."Account Name":=Copystr(Customer.Name, 1, 50);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterAccountNoOnValidateGetVendorBalAccount', '', true, true)]
    local procedure "Gen. Journal Line_OnAfterAccountNoOnValidateGetVendorBalAccount"(var GenJournalLine: Record "Gen. Journal Line"; var Vendor: Record "Vendor"; CallingFieldNo: Integer)
    begin
        GenJournalLine."Account Name":=Copystr(Vendor.Name, 1, 50);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterAccountNoOnValidateGetBankBalAccount', '', true, true)]
    local procedure "Gen. Journal Line_OnAfterAccountNoOnValidateGetBankBalAccount"(var GenJournalLine: Record "Gen. Journal Line"; var BankAccount: Record "Bank Account"; CallingFieldNo: Integer)
    begin
        GenJournalLine."Account Name":=Copystr(BankAccount.Name, 1, 50);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterAccountNoOnValidateGetFABalAccount', '', true, true)]
    local procedure "Gen. Journal Line_OnAfterAccountNoOnValidateGetFABalAccount"(var GenJournalLine: Record "Gen. Journal Line"; var FixedAsset: Record "Fixed Asset")
    begin
        GenJournalLine."Account Name":=Copystr(FixedAsset.Description, 1, 50);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterAccountNoOnValidateGetICPartnerAccount', '', true, true)]
    local procedure "Gen. Journal Line_OnAfterAccountNoOnValidateGetICPartnerAccount"(var GenJournalLine: Record "Gen. Journal Line"; var ICPartner: Record "IC Partner")
    begin
        GenJournalLine."Account Name":=Copystr(ICPartner.Name, 1, 50);
    end;
}
