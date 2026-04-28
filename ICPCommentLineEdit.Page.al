page 50046 ICPCommentLineEdit
{
    ApplicationArea = All;
    Caption = 'ICPCommentLineEdit';
    PageType = List;
    SourceTable = "Comment Line";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Table Name"; Rec."Table Name")
                {
                    ToolTip = 'Specifies the value of the Table Name field.';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("Date"; Rec."Date")
                {
                    ToolTip = 'Specifies the date the comment was created.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the comment itself.';
                }
                field(SalesHeaderComment; Rec.SalesHeaderComment)
                {
                    ToolTip = 'Sales Header Comment';
                }
                field(PurchHeaderComment; Rec.PurchHeaderComment)
                {
                    ToolTip = 'Purchase Header Comment';
                }
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies a code for the comment.';
                }
            }
        }
    }
}
