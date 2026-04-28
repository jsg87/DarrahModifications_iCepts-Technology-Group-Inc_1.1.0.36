Page 50016 "Customer Shipping Label"
{
    PageType = List;
    SourceTable = "Customer Shipping Label";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Label Report ID"; Rec."Label Report ID")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Auto Print Label"; Rec."Auto Print Label")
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
