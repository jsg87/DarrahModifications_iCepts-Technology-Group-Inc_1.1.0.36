codeunit 50019 ICPPurchaseHeaderHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeInsertEvent', '', false, False)]
    local procedure onBeforePurchaseHeaderInsert(var Rec: Record "Purchase Header")
    Begin
        //DE begin
        rec."User Id on Insert":=USERID;
        rec."Assigned User ID":=UserId; //06.19.23 
    //DE end
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeReleasePurchaseDoc', '', true, true)]
    local procedure OnBeforeReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; SkipCheckReleaseRestrictions: Boolean; IsHandled: Boolean)
    var
        PurchaseLines: record "Purchase Line";
        PurchaseHeaderInfo: Record "Purchase Header";
        TotalItemAmount: Decimal;
    begin
        if PurchaseHeaderInfo.Get(PurchaseHeader."Document Type", PurchaseHeader."No.")then begin
            PurchaseHeaderInfo.CalcFields("Minimum Order Amt.");
            If PurchaseHeaderInfo."Minimum Order Amt." <> 0 then begin
                PurchaseLines.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
                PurchaseLines.SetRange("Document No.", PurchaseHeader."No.");
                PurchaseLines.SetFilter(Type, 'Item');
                If PurchaseLines.FindSet()then repeat if PurchaseLines.Type = PurchaseLines.Type::Item then TotalItemAmount+=PurchaseLines.Amount;
                    until PurchaseLines.Next() = 0;
                If TotalItemAmount < PurchaseHeaderInfo."Minimum Order Amt." then begin
                    Error('Vendor Mimimum Order Amount has not been reached. Purchase Order will not be released!');
                    IsHandled:=true;
                end;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Buy-from Vendor No.', false, False)]
    local procedure onAfterBuyfromVendorNoValidate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
    Begin
        if Rec."Buy-from Vendor No." <> '' then rec.CreatePurchaseHeaderCommments(Rec); //rfm10366 Populate PO_header 10.24.23
    END;
}
