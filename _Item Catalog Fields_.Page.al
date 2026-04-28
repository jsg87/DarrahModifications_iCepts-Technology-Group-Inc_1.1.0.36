Page 50011 "Item Catalog Fields"
{
    AutoSplitKey = true;
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Item Catalog Fields";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = "Field Name";

                field("Reference No."; Rec."Reference No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Export Order"; Rec."Export Order")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(FieldID; Rec.FieldID)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Field Name"; Rec."Field Name")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Field Caption"; Rec."Field Caption")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Field Type"; Rec."Field Type")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    Visible = false;
                }
                field("Field Len"; Rec."Field Len")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    Visible = false;
                }
                field("Field Class"; Rec."Field Class")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    Visible = false;
                }
                field(Special; Rec.Special)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Export Field Type"; Rec."Export Field Type")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }
    actions
    {
    }
}
