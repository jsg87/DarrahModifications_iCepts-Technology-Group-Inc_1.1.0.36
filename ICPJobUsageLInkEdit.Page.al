page 50057 ICPJobUsageLInkEdit
{
    ApplicationArea = All;
    Caption = 'ICPJobUsageLInkEdit';
    PageType = List;
    SourceTable = "Job Usage Link";
    UsageCategory = Administration;
    Permissions = tabledata "Job Usage Link"=rmid;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Job No."; Rec."Job No.")
                {
                    ToolTip = 'Specifies the value of the Project No. field.', Comment = '%';
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                    ToolTip = 'Specifies the value of the Project Task No. field.', Comment = '%';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                field("External Id"; Rec."External Id")
                {
                    ToolTip = 'Specifies the value of the External Id field.', Comment = '%';
                }
            }
        }
    }
}
