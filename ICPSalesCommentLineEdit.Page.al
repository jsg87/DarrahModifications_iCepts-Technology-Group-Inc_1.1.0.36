page 50022 ICPSalesCommentLineEdit
{
    ApplicationArea = All;
    Caption = 'ICPSalesCommentLineEdit';
    PageType = List;
    SourceTable = "Sales Comment Line";
    UsageCategory = History;
    Editable = true;
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    Permissions = TableData "Sales Comment Line"=rimd;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.';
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
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies a code for the comment.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the comment itself.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the value of the Document Line No. field.';
                }
                field("Print On Credit Memo"; Rec."Print On Credit Memo")
                {
                    ToolTip = 'Specifies that this comment is printed on the sales credit memo document.';
                }
                field("Print On Invoice"; Rec."Print On Invoice")
                {
                    ToolTip = 'Specifies that this comment is printed on the sales invoice document.';
                }
                field("Print On Order Confirmation"; Rec."Print On Order Confirmation")
                {
                    ToolTip = 'Specifies that this comment line is printed on the sales order document.';
                }
                field("Print On Pick Ticket"; Rec."Print On Pick Ticket")
                {
                    ToolTip = 'Specifies that this comment line is printed on the pick ticket document.';
                }
                field("Print On Quote"; Rec."Print On Quote")
                {
                    ToolTip = 'Specifies that this comment line to print on the sales quote document.';
                }
                field("Print On Return Authorization"; Rec."Print On Return Authorization")
                {
                    ToolTip = 'Specifies that this comment line is printed on return authorizations.';
                }
                field("Print On Return Receipt"; Rec."Print On Return Receipt")
                {
                    ToolTip = 'Specifies that this comment line is printed on return receipts.';
                }
                field("Print On Shipment"; Rec."Print On Shipment")
                {
                    ToolTip = 'Specifies that this comment is printed on the sales shipment document.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                }
            }
        }
    }
}
