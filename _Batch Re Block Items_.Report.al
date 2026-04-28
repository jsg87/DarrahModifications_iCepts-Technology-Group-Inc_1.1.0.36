Report 50005 "Batch Re Block Items"
{
    // CCSI - 05/31/11 This report is to be run after the inventory quantity batch has been posted.  It re-blocks the items that were
    //                 temporarily unblocked (in the dataport that created the item journal line) so the quantity could be
    //                 entered in the journal line and posted.
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";

            column(ReportForNavId_1;1)
            {
            }
            trigger OnAfterGetRecord()
            begin
                if "Temp Unblocked" then begin
                    Blocked:=true;
                    "Temp Unblocked":=false;
                    Modify;
                end;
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
