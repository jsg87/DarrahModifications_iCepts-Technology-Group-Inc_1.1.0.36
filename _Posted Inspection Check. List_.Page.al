Page 50036 "Posted Inspection Check. List"
{
    CardPageID = "Posted Inspection Checklist";
    Editable = true; //was false 02.22.24dxd
    PageType = List;
    SourceTable = "Posted Inspection Checklist";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Document Line No."; Rec."Document Line No.")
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
                }
                field("Approval of Disposition"; Rec."Approval of Disposition")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("QA Notification"; Rec."QA Notification")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Is Complete"; Rec."Is Complete")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
    }
}
