Page 50024 "Vend Prod-Services"
{
    PageType = List;
    SourceTable = "Vend Prod-Services";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Prod Service"; Rec."Prod Service")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Lead Time"; Rec."Lead Time")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Quality; Rec.Quality)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Quality Standard"; Rec."Quality Standard")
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
