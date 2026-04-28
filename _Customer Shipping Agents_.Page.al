Page 50001 "Customer Shipping Agents"
{
    AutoSplitKey = false;
    MultipleNewLines = true;
    PageType = List;
    SourceTable = "Customer Shipping Agent";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Agent"; Rec."Shipping Agent")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Account No."; Rec."Account No.")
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
