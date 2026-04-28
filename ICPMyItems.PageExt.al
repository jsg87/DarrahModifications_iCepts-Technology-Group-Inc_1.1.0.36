PageExtension 50225 ICPMyItems extends "My Items"
{
    layout
    {
        addafter(Description)
        {
            field("Req. Category"; Rec."Req. Category")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Req. Cat.';
            }
            field("Item Lead Time"; Rec."Item Lead Time")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Lead Time';
            }
        }
        addafter(Inventory)
        {
            field("Reorder Quantity"; Rec."Reorder Quantity")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cantidad a pedir';
            }
            field("Reorder Point"; Rec."Reorder Point")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Last Direct Cost"; Rec."Last Direct Cost")
            {
                ApplicationArea = Basic, Suite;
            }
            field(NetAvailable; NetAvailable)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'NetAvail';
            }
        }
    }
    actions
    {
        addafter(Open)
        {
            action("<Action1240070008>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Excel Export List';
                RunObject = Page "My Items List";
            }
        }
    }
    var Item: Record Item;
    NetSupply: Decimal;
    NetDemand: Decimal;
    NetAvailable: Decimal;
}
