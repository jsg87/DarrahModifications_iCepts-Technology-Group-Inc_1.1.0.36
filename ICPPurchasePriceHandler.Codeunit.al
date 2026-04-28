codeunit 50021 ICPPurchasePriceHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Purchase Price", 'OnBeforeInsertEvent', '', false, false)]
    local procedure PurchasePriceOnBeforeInsert(var Rec: Record "Purchase Price"; RunTrigger: Boolean)
    begin
        Rec."User ID":=UserId(); //DE47
    end;
}
