Report 50106 "Clear Item Unit Price"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";

            column(ReportForNavId_1;1)
            {
            }
            trigger OnAfterGetRecord()
            begin
                if "Unit Price" = 0 then CurrReport.Skip;
                "Unit Price":=0;
                Modify;
            end;
            trigger OnPostDataItem()
            begin
                Message('Processing Complete');
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
}
