Page 50006 "Sales Return Attributes"
{
    PageType = List;
    SourceTable = "Return Attributes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item Attribute"; Rec."Item Attribute")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
    }
}
