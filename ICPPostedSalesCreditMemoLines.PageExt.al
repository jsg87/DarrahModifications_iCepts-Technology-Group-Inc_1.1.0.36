PageExtension 50174 ICPPostedSalesCreditMemoLines extends "Posted Sales Credit Memo Lines"
{
    layout
    {
        addafter("Job No.")
        {
            field("Job Task No."; Rec."Job Task No.")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the Job Task No. on the Job that the Credit Memo Line is linked to';
            }
        }
    }
}
