codeunit 50018 ICPMyItemHandler
{
    [EventSubscriber(ObjectType::Table, Database::"My Item", 'OnBeforeValidateEvent', 'Item No.', true, true)]
    local procedure "Item_OnBeforeValidateBlocked"(var Rec: Record "My Item")
    var
        Item: Record Item;
    begin
        If Item.Get(rec."Item No.")Then begin
            //DE22 begin
            rec."Req. Category":=Item."Requisition Category";
            rec."Item Lead Time":=Item."Lead Time Calculation";
            rec."Last Direct Cost":=Item."Last Direct Cost";
            rec."Reorder Point":=Item."Reorder Point";
            rec."Reorder Quantity":=Item."Reorder Quantity";
            Item.CALCFIELDS(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. in Transit", "Purch. Req. Receipt (Qty.)", "Qty. on Sales Order", "Qty. on Service Order", "Qty. on Component Lines");
            rec.QtyOnPOs:=Item."Qty. on Purch. Order";
            rec.QtyOnSOs:=Item."Qty. on Sales Order";
        // rec.QtyOnJobs := Item."Job Qty Remaining";
        // rec.QtyOnPlan := Item."Qty. on Planning Lines";
        end;
    //DE22 end
    end;
}
