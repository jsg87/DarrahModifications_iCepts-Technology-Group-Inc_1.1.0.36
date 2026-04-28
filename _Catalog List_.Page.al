Page 50009 "Catalog List"
{
    CardPageID = "Catalog Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Catalog Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Table Name"; Rec."Table Name")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Reference No."; Rec."Reference No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Export Catalog"; Rec."Export Catalog")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Job Queue Name"; Rec."Job Queue Name")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Include Headers"; Rec."Include Headers")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Export File Type"; Rec."Export File Type")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Field Separator"; Rec."Field Separator")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Export Method"; Rec."Export Method")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Export Destination"; Rec."Export Destination")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Email Subject"; Rec."Email Subject")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Email Body"; Rec."Email Body")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("FTP Destination Username"; Rec."FTP Destination Username")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("FTP Destination Password"; Rec."FTP Destination Password")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("FTP Destination Directory"; Rec."FTP Destination Directory")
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
