Page 50019 "Posted Inspection Checklist"
{
    // DE62 Aug 22 2016 Jane Feger.  Made additional fields editable.
    // DE - Added Item Picture factbox
    Editable = true;
    PageType = Card;
    SourceTable = "Posted Inspection Checklist";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field(Received; Rec.Received)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Shipping Container"; Rec."Shipping Container")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Part Packaging"; Rec."Part Packaging")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Packing List Provided"; Rec."Packing List Provided")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Part No. Accurate"; Rec."Part No. Accurate")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Quantity Accurate"; Rec."Quantity Accurate")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("PO No. Listed"; Rec."PO No. Listed")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Visual Inspection"; Rec."Visual Inspection")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Dimensional Inspection"; Rec."Dimensional Inspection")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Disposition; Rec.Disposition)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Details; Rec.Details)
                {
                    ApplicationArea = Basic, Suite;
                    MultiLine = true;
                }
                field("Approval of Disposition"; Rec."Approval of Disposition")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                }
                field("QA Notification"; Rec."QA Notification")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                }
                field("Is Complete"; Rec."Is Complete")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Pictures)
            {
                Caption = 'Pictures';

                field("Picture 1"; Rec."Picture 1")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Picture 2"; Rec."Picture 2")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Picture 3"; Rec."Picture 3")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Picture 4"; Rec."Picture 4")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1240070019; Links)
            {
                ApplicationArea = Basic, Suite;
                Visible = true;
            }
        }
    }
    actions
    {
        area(navigation)
        {
            action("Posted Purchase Receipt")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Purchase Receipt';
                RunObject = Page "Posted Purchase Receipt";
                RunPageLink = "No."=field("Document No.");
            }
        }
        area(reporting)
        {
            action("<Action1240070031>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Incoming Inspection Checklist';
                Image = Print;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.SetRange("Document No.", Rec."Document No.");
                    Rec.SetRange("Document Line No.", Rec."Document Line No.");
                    Report.Run(Report::"Incoming Inspection Checklist", true, true, Rec);
                    Rec.SetRange("Document No.");
                    Rec.SetRange("Document Line No.");
                end;
            }
        }
    }
}
