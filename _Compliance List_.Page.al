Page 50042 "Compliance List"
{
    CardPageID = "Compliance Card";
    DelayedInsert = true;
    PageType = List;
    SourceTable = Compliance;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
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
    var ItemT: Record Item;
    CompCard: Page "Compliance Card";
    procedure SetItem(passInItem: Record Item)
    begin
        ItemT:=passInItem;
    end;
}
