report 50140 ClearJobNumber
{
    Caption = 'ClearJobNumber';
    ProcessingOnly = true;

    dataset
    {
        dataitem(SalesLine; "Sales Line")
        {
            RequestFilterFields = "No.";

            column(JobNo; "Job No.")
            {
            }
            trigger OnAfterGetRecord()
            begin
                if "Document Type" = "Document Type"::Order then Begin
                    If "Job No." <> '' then begin
                        "Job No.":='';
                        Modify;
                        lncount:=lncount + 1;
                    end;
                end;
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
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    var lncount: Integer;
}
