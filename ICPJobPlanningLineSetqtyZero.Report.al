report 50013 ICPJobPlanningLineSetqtyZero
{
    ApplicationArea = All;
    Caption = 'ICPJobPlanningLineSetqtyZero';
    UsageCategory = Administration;
    Permissions = tabledata "Job Planning Line"=rimd;
    ProcessingOnly = true;

    dataset
    {
        dataitem(JobPlanningLine; "Job Planning Line")
        {
            DataItemTableView = sorting("Job No.", "Job Task No.", "Line No.");
            RequestFilterFields = "Job No.", "Job Task No.";

            column(JobNo; "Job No.")
            {
            }
            column(JobTaskNo; "Job Task No.")
            {
            }
            column(Status; Status)
            {
            }
            trigger OnPreDataItem()
            begin
                cc:=0;
            end;
            trigger OnAfterGetRecord()
            begin
                if(JobPlanningLine."Qty. Invoiced" <> 0) OR (JobPlanningLine."Qty. Transferred to Invoice" <> 0)THEN BEGIN
                    JobPlanningLine."Qty. Invoiced":=0;
                    JobPlanningLine."Qty. Transferred to Invoice":=0;
                    JobPlanningLine.Modify();
                    cc+=1;
                END;
            end;
            trigger OnPostDataItem()
            begin
                message('Total records %1 updated.', cc);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var cc: Integer;
}
