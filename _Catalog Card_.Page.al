Page 50007 "Catalog Card"
{
    // //IC6.4 11/14/17 Doug McIntosh, Cost Control Software
    //   - Update to support Catalog "CC" Functionality
    //     - Added FasTab "Export Copy" and all Fields thereunder
    PageType = Card;
    SourceTable = "Catalog Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Export Catalog"; Rec."Export Catalog")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Include Headers"; Rec."Include Headers")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Table Name"; Rec."Table Name")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Type';
                }
                field("Reference No."; Rec."Reference No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Name; REC.Name)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Job Queue Name"; Rec."Job Queue Name")
                {
                    ApplicationArea = Basic, Suite;

                    trigger OnLookup(var Text: Text): Boolean var
                        JobQueueEntry: Record "Job Queue Entry";
                    begin
                        if Page.RunModal(Page::"Job Queue Entries", JobQueueEntry) = Action::LookupOK then begin
                            Rec."Job Queue Name":=JobQueueEntry."Job Name";
                        end;
                    end;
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
                field("Qty. On Hand Calc Method"; Rec."Qty. On Hand Calc Method")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("QOH SO-PO Date Range"; Rec."QOH SO-PO Date Range")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Enter a "Date Calc term" here, (e.g. 30D, 3M, etc, starting on WORKDATE), to consider SOs and/or POs in QOH Calculations. Leave Blank for WORKDATE';
                }
                field("QOH Low Limit"; Rec."QOH Low Limit")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("For QOH Less than Low Limit"; Rec."For QOH Less than Low Limit")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Low Stock Msg"; Rec."Low Stock Msg")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("QOH Hi Limit"; Rec."QOH Hi Limit")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("For QOH More than Hi Limit"; Rec."For QOH More than Hi Limit")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            group("Export Copy")
            {
                field("Send an Email Copy"; Rec."Export a Copy")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("CC File Type"; Rec."CC  Export File Type")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("CC Field Separator"; Rec."CC Field Separator")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("CC Email Subject"; Rec."CC Email Subject")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("CC Email Addresses"; Rec."CC Email Addresses")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            group(Ranges)
            {
                part(Control1240070018; "Item Catalog Items")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'For Each';
                    SubPageLink = Table=field("Table Name"), "Reference No."=field("Reference No.");
                }
                part(Control1240070017; "Item Catalog Fields")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Export These Fields';
                    SubPageLink = Table=field("Table Name"), "Reference No."=field("Reference No.");
                }
            }
            group("Excluded Items")
            {
                part(Control1240070028; "Item Catalog Excluded Item")
                {
                    ApplicationArea = Basic, Suite;
                    SubPageLink = Table=field("Table Name"), "Reference No."=field("Reference No.");
                }
            }
        }
    }
    actions
    {
        area(navigation)
        {
            group("<Action10>")
            {
                Caption = 'Job &Queue';

                action("Job Queue Entries")
                {
                    ApplicationArea = Basic, Suite;
                    RunObject = Page "Job Queue Entries";
                }
                action("Job Queue Log")
                {
                    ApplicationArea = Basic, Suite;
                    RunObject = Page "Job Queue Log Entries";
                }
                action("Job Queue Setup")
                {
                    ApplicationArea = Basic, Suite;
                    RunObject = Page "Concurrent Session List";
                }
            }
        }
    }
    trigger OnClosePage()
    begin
        CheckFieldLines; //Force 'Inventory' Field Export Type to be 'Text' under certain conditions
    end;
    procedure CheckFieldLines()
    var
        FieldLines: Record "Item Catalog Fields";
    begin
        if((Rec."For QOH Less than Low Limit" <> Rec."for qoh less than low limit"::"Don't Change") and (Rec."For QOH Less than Low Limit" <> Rec."for qoh less than low limit"::"Use Zero Qty")) or (Rec."For QOH More than Hi Limit" <> Rec."for qoh more than hi limit"::"Don't Change")then begin
            FieldLines.SetRange(Table, Rec."Table Name");
            FieldLines.SetRange("Reference No.", Rec."Reference No.");
            if FieldLines.FindSet then repeat if FieldLines."Field Name" = 'Inventory' then begin
                        FieldLines."Export Field Type":='Text';
                        FieldLines.Modify;
                    end;
                until FieldLines.Next = 0;
        end;
    end;
}
