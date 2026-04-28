Report 50014 "Update Sales Line Shipping Adv"
{
    // DE6.2  One Time report to update new field in sales Line - Shipping Advice.
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.");

            column(ReportForNavId_1;1)
            {
            }
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLink = "Document Type"=field("Document Type"), "Document No."=field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                column(ReportForNavId_2;2)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    "Shipping Advice":="Sales Header"."Shipping Advice";
                    Modify;
                end;
            }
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
