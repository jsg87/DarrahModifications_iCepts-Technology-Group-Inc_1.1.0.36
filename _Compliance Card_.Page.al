Page 50044 "Compliance Card"
{
    DelayedInsert = true;
    PageType = Card;
    SourceTable = Compliance;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Documentation Accepted"; Rec."Documentation Accepted")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Date Received"; Rec."Date Received")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
    }
    trigger OnNextRecord(Steps: Integer): Integer begin
    // "Item No." := ItemT."No.";
    // "Item No." := rec."No.";
    end;
    var ItemT: Record Item;
    procedure SetItem(passInItem: Record Item)
    begin
        ItemT:=passInItem;
    end;
}
