PageExtension 50109 ICPItemLedgerEntries extends "Item Ledger Entries"
{
    layout
    {
        //Unsupported feature: Property Deletion (Visible) on ""Return Reason Code"(Control 20)".
        addafter(Description)
        {
        }
        addafter("Return Reason Code")
        {
            field("Adj.Comment"; Rec."Adj.Comment")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        moveafter("Document No."; "Job No.")
    }
}
