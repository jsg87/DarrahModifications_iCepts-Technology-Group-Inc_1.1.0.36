PageExtension 50173 ICPPostedSalesInvoiceLines extends "Posted Sales Invoice Lines"
{
    layout
    {
        addafter("Job No.")
        {
            field("Job Task No."; Rec."Job Task No.")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the Job Task No. for the job that the sales invoice line is linked to';
                Visible = false;
            }
        }
    }
}
