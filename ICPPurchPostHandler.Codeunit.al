codeunit 50042 ICPPurchPostHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnPostPurchLineOnBeforeInsertReturnShipmentLine', '', true, true)]
    local procedure "Purch.-Post_OnPostPurchLineOnBeforeInsertReturnShipmentLine"(var PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; ReturnShptHeader: Record "Return Shipment Header"; TempPurchLineGlobal: Record "Purchase Line"; RoundingLineInserted: Boolean; xPurchaseLine: Record "Purchase Line")
    var
        InspectChecklist: record "Inspection Checklist";
        PstdInspectChecklist: record "Posted Inspection Checklist";
        PurchRcptLine: record "Purch. Rcpt. Line";
        InvtSetup: Record "Inventory Setup";
        DE13Text001: Label 'ENU=Pstd. Inspection Checklist %1, Part No. %2';
        DE13Text002: Label 'ENU=A Receipt of Part # %1, Quantity %2 on Purch. Receipt No.  %3 is being sent to Location %4 - damaged goods';
        NewRecordRef: RecordRef;
        RecordLinkMgt: Codeunit "Record Link Management";
    begin
        //DE13 START
        IF PurchaseLine."Qty. to Receive" > 0 THEN BEGIN
            InspectChecklist.SETRANGE("Document No.", PurchaseHeader."No.");
            InspectChecklist.SETRANGE("Document Line No.", PurchaseLine."Line No.");
            IF InspectChecklist.FINDFIRST THEN BEGIN
                InvtSetup.GET;
                PstdInspectChecklist.INIT;
                InspectChecklist.CALCFIELDS("Picture 1", "Picture 2", "Picture 3", "Picture 4");
                PstdInspectChecklist.TRANSFERFIELDS(InspectChecklist);
                PstdInspectChecklist."Document No.":=PurchRcptLine."Document No.";
                PstdInspectChecklist."Document Line No.":=PurchRcptLine."Line No.";
                PstdInspectChecklist."Order No.":=PurchaseHeader."No.";
                PstdInspectChecklist."Posting Date":=PurchaseHeader."Posting Date";
                IF(PstdInspectChecklist.Disposition = PstdInspectChecklist.Disposition::"Returned for Rework (Explain Below)") OR (PstdInspectChecklist.Disposition = PstdInspectChecklist.Disposition::"Rejected (Explain Below)")THEN PstdInspectChecklist."QA Notification":=InvtSetup."Quality Assurance Mgr.";
                PstdInspectChecklist.INSERT;
                PstdInspectChecklist.COPYLINKS(InspectChecklist);
                InspectChecklist.DELETE;
                // BCUpgrade DLB 
                IF(PstdInspectChecklist.Disposition = PstdInspectChecklist.Disposition::"Returned for Rework (Explain Below)") OR (PstdInspectChecklist.Disposition = PstdInspectChecklist.Disposition::"Rejected (Explain Below)")THEN IF(InvtSetup."Quality Assurance Location" <> '') AND (InvtSetup."Quality Assurance Mgr." <> '')THEN BEGIN // and ISSERVICETIER
                        PstdInspectChecklist.GET(PurchRcptLine."Document No.", PurchRcptLine."Line No.");
                        NewRecordRef.OPEN(50003);
                        NewRecordRef.GETTABLE(PstdInspectChecklist);
                        /*    RecordLinkMgt.CreateNofityEntry(NewRecordRef,
                        'dynamicsnav://///runpage?page=50019&bookmark=' + FORMAT(NewRecordRef.RECORDID, 0, 10) + '&mode=Edit',
                        STRSUBSTNO(DE13Text001, PstdInspectChecklist."Document No.", PstdInspectChecklist."Item No."),
                        STRSUBSTNO(DE13Text002, PstdInspectChecklist."Item No.", "Qty. to Receive",
                          PstdInspectChecklist."Document No.", InvtSetup."Quality Assurance Location"),
                        TRUE,
                        InvtSetup."Quality Assurance Mgr."); */
                        NewRecordRef.CLOSE;
                    END; //
            END;
        END;
    //DE13 FINISH
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnFinalizePostingOnBeforeUpdateWhseDocuments', '', true, true)]
    local procedure "Purch.-Post_OnFinalizePostingOnBeforeUpdateWhseDocuments"(var PurchaseHeader: Record "Purchase Header"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; TempWarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; TempWarehouseShipmentHeader: Record "Warehouse Shipment Header"; WarehouseReceive: Boolean; WarehouseShip: Boolean; var IsHandled: Boolean)
    begin
        //DE29 Begin
        IF PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Return Order" THEN BEGIN
            PurchaseHeader."Purchase Return Closed":=TRUE;
            PurchaseHeader.MODIFY;
        END; //DE29
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeDeleteAfterPosting', '', true, true)]
    local procedure "Purch.-Post_OnBeforeDeleteAfterPosting"(var PurchaseHeader: Record "Purchase Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var SkipDelete: Boolean; CommitIsSupressed: Boolean; var TempPurchLine: Record "Purchase Line"; var TempPurchLineGlobal: Record "Purchase Line")
    var
        PurchLineReserve: Codeunit "Purch. Line-Reserve";
        WarehouseRequest: Record "Warehouse Request";
    begin
        IF PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Return Order" THEN BEGIN //DE29
            SkipDelete:=True;
            PurchLineReserve.DeleteInvoiceSpecFromHeader(PurchaseHeader); //BCUpgrade DLB Check if works.
            //BCUpgrade DLB  ResetTempLines(TempPurchLine);
            DeleteItemChargeAssgnt(PurchaseHeader);
            WarehouseRequest.DeleteRequest(DATABASE::"Purchase Line", PurchaseHeader."Document Type".AsInteger(), PurchaseHeader."No.");
        end;
    end;
    local procedure DeleteItemChargeAssgnt(PurchHeader: Record "Purchase Header")
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
    begin
        ItemChargeAssgntPurch.SetRange("Document Type", PurchHeader."Document Type");
        ItemChargeAssgntPurch.SetRange("Document No.", PurchHeader."No.");
        if not ItemChargeAssgntPurch.IsEmpty()then ItemChargeAssgntPurch.DeleteAll();
    end;
}
