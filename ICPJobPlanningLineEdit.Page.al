page 50055 ICPJobPlanningLineEdit
{
    ApplicationArea = All;
    Caption = 'ICPJobPlanningLineEdit';
    PageType = List;
    SourceTable = "Job Planning Line";
    UsageCategory = Administration;
    Editable = true;
    Permissions = tabledata "Job Planning Line"=rmd;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Job Ledger Entry No."; Rec."Job Ledger Entry No.")
                {
                    ToolTip = 'Specifies the value of the Project Ledger Entry No. field.', Comment = '%';
                }
                field("Job No."; Rec."Job No.")
                {
                    ToolTip = 'Specifies the number of the related project.';
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                    ToolTip = 'Specifies the number of the related project task.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the planning line''s entry number.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies a document number for the planning line.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the value of the Document Date field.', Comment = '%';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ToolTip = 'Specifies the total cost for the planning line. The total cost is in the project currency, which comes from the Currency Code field in the Project Card.';
                }
                field("Total Cost (LCY)"; Rec."Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the total cost for the planning line. The amount is in the local currency.';
                }
                field("Qty. to Transfer to Journal"; Rec."Qty. to Transfer to Journal")
                {
                    ToolTip = 'Specifies the quantity you want to transfer to the project journal. Its default value is calculated as quantity minus the quantity that has already been posted, if the Apply Usage Link check box has been selected.';
                }
                field("Qty. to Transfer to Invoice"; Rec."Qty. to Transfer to Invoice")
                {
                    ToolTip = 'Specifies the quantity that has been transferred to a sales invoice or credit memo.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of project planning line.';
                }
                field("Qty. Transferred to Invoice"; Rec."Qty. Transferred to Invoice")
                {
                    Editable = true;
                }
                field("Qty. Invoiced"; Rec."Qty. Invoiced")
                {
                    Editable = true;
                }
                field("Ledger Entry Type"; Rec."Ledger Entry Type")
                {
                }
                field("Ledger Entry No."; Rec."Ledger Entry No.")
                {
                }
                field("Usage Link"; Rec."Usage Link")
                {
                }
                field(Type; Rec.Type)
                {
                }
            }
        }
    }
}
