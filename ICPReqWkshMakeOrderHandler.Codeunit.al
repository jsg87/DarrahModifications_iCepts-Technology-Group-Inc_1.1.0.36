codeunit 50036 ICPReqWkshMakeOrderHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", 'OnBeforeInsertPurchOrderLine', '', true, true)]
    local procedure "Req. Wksh.-Make Order_OnBeforeInsertPurchOrderLine"(var RequisitionLine: Record "Requisition Line"; var PurchaseHeader: Record "Purchase Header"; var NextLineNo: Integer; var IsHandled: Boolean; var PrevPurchCode: Code[10]; var PrevShipToCode: Code[10]; var PlanningResiliency: Boolean; TempDocumentEntry: Record "Document Entry"; var SuppressCommit: Boolean; var PostingDateReq: Date; var ReferenceReq: Text[35]; var OrderDateReq: Date; var ReceiveDateReq: Date; var OrderCounter: Integer; var HideProgressWindow: Boolean; var PrevLocationCode: Code[10]; var LineCount: Integer; var PurchOrderHeader: Record "Purchase Header"; PurchasingCode: Record "Purchasing"; var PurchOrderLine: Record "Purchase Line")
    begin
        //DE56 START
        IF RequisitionLine."Requested Delivery Date" <> 0D THEN PurchOrderLine.VALIDATE("Requested Receipt Date", RequisitionLine."Requested Delivery Date");
        //DE renamed Requested Receipt Date to Requested Delivery Date //dxd note
        //DE56 FINISH
        //DE57 start
        PurchOrderLine."Item Reference No.":=RequisitionLine."Cross-Reference No.";
        PurchOrderLine."Item Reference Unit of Measure":=RequisitionLine."Unit of Measure (Cross Ref.)";
        PurchOrderLine."Item Reference Type":=RequisitionLine."Item Reference Type";
        PurchOrderLine."Item Reference Type No.":=RequisitionLine."Cross-Reference Type No.";
        //DE57 stop
        PurchOrderLine."Vendor Item No.":='';
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", 'OnBeforeInsertHeader', '', true, true)]
    local procedure "Req. Wksh.-Make Order_OnBeforeInsertHeader"(RequisitionLine: Record "Requisition Line"; PurchaseHeader: Record "Purchase Header"; var OrderDateReq: Date; var PostingDateReq: Date; var ReceiveDateReq: Date; var ReferenceReq: Text[35])
    begin
        //DE
        PurchaseHeader."User Id on Insert":=USERID; //DE35 ADDED
        IF RequisitionLine."Shipment Method Code" <> '' THEN PurchaseHeader."Shipment Method Code":=RequisitionLine."Shipment Method Code";
    //DE end
    end;
}
