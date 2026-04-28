Page 50018 "Inspection Checklist"
{
    // DE35 Nov 2 2012 Jane Feger - Added new Field, Is Complete
    PageType = Card;
    SourceTable = "Inspection Checklist";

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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;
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
                field("1st Article"; Rec."1st Article")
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
                    Editable = true; //02.23.24 dxd
                }
                field("Dimensional Inspection"; Rec."Dimensional Inspection")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true; //02.22.24dxd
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
                    Editable = true; //02.22.24 dxd
                }
                field("Is Complete"; Rec."Is Complete")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        /*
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
            */
        }
        area(factboxes)
        {
            systempart(Control1240070020; Links)
            {
                ApplicationArea = Basic, Suite;
                Visible = true;
            }
        }
    }
    actions
    {
    }
}
