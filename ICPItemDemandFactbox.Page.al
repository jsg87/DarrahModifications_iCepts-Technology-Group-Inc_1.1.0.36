page 50037 ICPItemDemandFactbox
{
    ApplicationArea = All;
    Caption = 'Item Demand Facts Box';
    PageType = CardPart;
    SourceTable = Item;
    Editable = false;

    layout
    {
        area(content)
        {
            Group(General)
            {
                Caption = '';

                field("Qty. on Sales Quote"; Rec."Qty. on Sales Quote")
                {
                    ToolTip = 'Specifies the value of the Qty. on Sales Quote field.';
                }
                field("Qty. on Sales Order"; Rec."Qty. on Sales Order")
                {
                    ToolTip = 'Specifies how many units of the item are allocated to sales orders, meaning listed on outstanding sales orders lines.';
                }
                field("Qty. on Component Lines"; Rec."Qty. on Component Lines")
                {
                    ToolTip = 'Specifies how many units of the item are allocated as production order components, meaning listed under outstanding production order lines.';
                }
                field("Qty. on Asm. Component"; Rec."Qty. on Asm. Component")
                {
                    ToolTip = 'Specifies how many units of the item are allocated as assembly components, which means how many are listed on outstanding assembly order lines.';
                }
                field("Qty. on Job Order"; Rec."Qty. on Job Order")
                {
                    ToolTip = 'Specifies how many units of the item are allocated to jobs, meaning listed on outstanding job planning lines.';
                }
                field("Qty. on Service Order"; Rec."Qty. on Service Order")
                {
                    ToolTip = 'Specifies how many units of the item are allocated to service orders, meaning listed on outstanding service order lines.';
                }
                field(NetDemand; NetDemand)
                {
                    ToolTip = 'Total Demand';
                }
                field(NetAvailable; NetAvailable)
                {
                    ToolTip = 'Total Supply - Total Demand';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        if Item.Get(Rec."No.")then begin
            Item.CalcFields("Qty. on Sales Quote", "Qty. on Sales Order", "Qty. on Component Lines", "Qty. on Asm. Component", "Qty. on Job Order", "Qty. on Service Order", Inventory, "Purch. Req. Receipt (Qty.)", "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Assembly Order", "Qty. in Transit");
            NetSupply:=Item.Inventory + Item."Purch. Req. Receipt (Qty.)" + Item."Qty. on Purch. Order" + Item."Qty. on Prod. Order" + item."Qty. on Assembly Order" + item."Qty. on Job Order";
            NetDemand:=item."Qty. on Sales Order" + item."Qty. on Component Lines" + Item."Qty. on Asm. Component" + Item."Qty. on Job Order" + Item."Qty. on Service Order";
            //Item."Qty. on Sales Quote" +  //do not include Sales Quote per Darrah 12.27.24
            NetAvailable:=NetSupply - NetDemand;
        end;
    end;
    var Item: Record Item;
    NetSupply: Decimal;
    NetDemand: Decimal;
    NetAvailable: Decimal;
}
