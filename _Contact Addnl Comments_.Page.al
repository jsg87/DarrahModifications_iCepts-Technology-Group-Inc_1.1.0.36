Page 50038 "Contact Addnl Comments"
{
    // DE45 - Oct 21 2013 Jane Feger.  Created for Salesperson Contact Comments
    AutoSplitKey = true;
    Caption = 'Contact Sub Comments';
    DataCaptionFields = "No.";
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "Rlshp. Mgt. Addnl Comment Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Parent Line No."; Rec."Parent Line No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
            }
        }
    }
    actions
    {
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetUpNewLine();
    end;
}
