Page 50026 "My Items List"
{
    // //DE22 Julia Baxter - - Added to My Items Page: to go to My Item List Page, so can Send to Excel
    // //DE22.1  Julia Baxter -- Added the field Reorder Point
    Caption = 'My Items';
    Editable = false;
    PageType = List;
    SourceTable = "My Item";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    begin
                        GetItem;
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Req. Category"; Rec."Req. Category")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Item Lead Time"; Rec."Item Lead Time")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(QtyOnJobs; Rec.QtyOnJobs)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(QtyOnPOs; Rec.QtyOnPOs)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(QtyOnSOs; Rec.QtyOnSOs)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(QtyOnPlan; Rec.QtyOnPlan)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(NetAvailable; NetAvailable)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Net Avail';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(Open)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Open';
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Return';

                trigger OnAction()
                begin
                    OpenItemCard;
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        //ACC
        if Item.Get(Rec."Item No.")then begin
            Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. in Transit", "Purch. Req. Receipt (Qty.)", "Qty. on Sales Order", "Qty. on Service Order", "Qty. on Component Lines");
            NetSupply:=Item.Inventory + Item."Purch. Req. Receipt (Qty.)" + Item."Qty. on Purch. Order" + Item."Qty. on Prod. Order" + Item."Qty. in Transit";
            NetDemand:=Item."Qty. on Sales Order" + Item."Qty. on Service Order" + Item."Qty. on Component Lines";
            NetAvailable:=NetSupply - NetDemand;
            Rec.QtyOnPOs:=Item."Qty. on Purch. Order";
            Rec.QtyOnSOs:=Item."Qty. on Sales Order";
        end;
    end;
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(Item);
    end;
    trigger OnOpenPage()
    begin
        Rec.SetRange("User ID", UserId);
    end;
    var Item: Record Item;
    NetSupply: Decimal;
    NetDemand: Decimal;
    NetAvailable: Decimal;
    procedure GetItem()
    begin
        Clear(Item);
        if Item.Get(Rec."Item No.")then Item.CalcFields(Item.Inventory);
    end;
    procedure OpenItemCard()
    begin
        if Item.Get(Rec."Item No.")then Page.Run(Page::"Item Card", Item);
    end;
}
