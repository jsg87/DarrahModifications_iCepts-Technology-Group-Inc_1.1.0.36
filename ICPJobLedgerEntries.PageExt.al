PageExtension 50127 ICPJobLedgerEntries extends "Job Ledger Entries"
{
    layout
    {
        modify("Job Task No.")
        {
            Editable = false;
        }
        modify(Type)
        {
            Editable = false;
        }
        modify("No.")
        {
            Editable = false;
        }
        modify("Gen. Bus. Posting Group")
        {
            Editable = false;
        }
        modify("Gen. Prod. Posting Group")
        {
            Editable = false;
        }
        modify("Job Posting Group")
        {
            Editable = false;
        }
        modify("Variant Code")
        {
            Editable = false;
        }
        modify("Work Type Code")
        {
            Editable = false;
        }
        modify("Unit of Measure Code")
        {
            Editable = false;
        }
        modify("Direct Unit Cost (LCY)")
        {
            Editable = false;
        }
        modify("Unit Price")
        {
            Editable = false;
        }
        modify("Line Amount")
        {
            Editable = false;
        }
        modify("Line Discount Amount")
        {
            Editable = false;
        }
        modify("Line Discount %")
        {
            Editable = false;
        }
        modify("Amt. to Post to G/L")
        {
            Editable = false;
        }
        modify("Amt. Posted to G/L")
        {
            Editable = false;
        }
        modify("Original Unit Cost")
        {
            Editable = false;
        }
        modify("Original Total Cost")
        {
            Editable = false;
        }
        modify("Original Total Cost (ACY)")
        {
            Editable = false;
        }
        modify("Serial No.")
        {
            Editable = false;
        }
        modify("Ledger Entry Type")
        {
            Editable = false;
        }
        modify("Ledger Entry No.")
        {
            Editable = false;
        }
        modify(Adjusted)
        {
            Editable = false;
        }
        modify("DateTime Adjusted")
        {
            Editable = false;
        }
        addafter(Description)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = Basic, Suite;
                Editable = false;
                ToolTip = 'Additional descriptioin added for Job Posting';
            }
        }
    }
}
