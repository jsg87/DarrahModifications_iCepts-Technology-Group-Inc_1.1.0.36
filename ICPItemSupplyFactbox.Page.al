page 50032 ICPItemSupplyFactbox
{
    ApplicationArea = All;
    Caption = 'Item Supply FactBox';
    PageType = CardPart;
    SourceTable = Item;
    Editable = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = '';

                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the total quantity of the item that is currently in inventory at all locations.';
                }
                field("Purch. Req. Receipt (Qty.)"; Rec."Purch. Req. Receipt (Qty.)")
                {
                    ToolTip = 'Specifies the value of the Purch. Req. Receipt (Qty.) field.';
                }
                field("Qty. on Purch. Order"; Rec."Qty. on Purch. Order")
                {
                    ToolTip = 'Specifies how many units of the item are inbound on purchase orders, meaning listed on outstanding purchase order lines.';
                }
                field("Qty. on Prod. Order"; Rec."Qty. on Prod. Order")
                {
                    ToolTip = 'Specifies how many units of the item are allocated to production orders, meaning listed on outstanding production order lines.';
                }
                field("Qty. on Assembly Order"; Rec."Qty. on Assembly Order")
                {
                    ToolTip = 'Specifies how many units of the item are allocated to assembly orders, which is how many are listed on outstanding assembly order headers.';
                }
                field("Qty. on Job Order"; Rec."Qty. on Job Order")
                {
                    ToolTip = 'Specifies how many units of the item are allocated to jobs, meaning listed on outstanding job planning lines.';
                }
                field(NetSupply; NetSupply)
                {
                    ToolTip = 'Total';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        if Item.Get(Rec."No.")then begin
            Item.CalcFields(Inventory, "Purch. Req. Receipt (Qty.)", "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. in Transit", "Qty. on Assembly Order", "Qty. on Job Order");
            NetSupply:=Item.Inventory + Item."Purch. Req. Receipt (Qty.)" + Item."Qty. on Purch. Order" + Item."Qty. on Prod. Order" + item."Qty. on Assembly Order" + item."Qty. on Job Order";
        end;
    end;
    var Item: Record Item;
    NetSupply: Decimal;
}
