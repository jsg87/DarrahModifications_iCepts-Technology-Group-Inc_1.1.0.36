page 50060 "ITGMassBomComponentAuditList"
{
    /*
    iCepts WRW 02/07/25 - RFM10563 Mass BOM Component Item Replacement
    */
    ApplicationArea = Basic, Suite;
    Caption = 'Mass BOM Component Replacement Audit List';
    PageType = List;
    Editable = false;
    SourceTable = "ITGMassBomComponentAudit";
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Parent Item No."; Rec."Parent Item No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Assembly BOM"; Rec."Assembly BOM")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Component Ref';
                }
                field("Position 2"; Rec."Position 2")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Position 3"; Rec."Position 3")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Machine No."; Rec."Machine No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Lead-Time Offset"; Rec."Lead-Time Offset")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("BOM Description"; Rec."BOM Description")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Resource Usage Type"; Rec."Resource Usage Type")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Installed in Line No."; Rec."Installed in Line No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Installed in Item No."; Rec."Installed in Item No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("MFG Notes"; Rec."MFG Notes")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Replacement No."; Rec."Replacement No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Replacement No. Description"; Rec."Replacement No. Description")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Date/Time Stamp Updated"; Rec."Date/Time Stamp")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
}
