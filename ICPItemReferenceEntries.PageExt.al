PageExtension 50192 ICPItemReferenceEntries extends "Item Reference Entries"
{
    layout
    {
        addafter("Reference No.")
        {
            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Variant Code")
        {
            field("Print on Shipment"; Rec."Print on Shipment")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Print on Invoice"; Rec."Print on Invoice")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Print on Acknowledgement"; Rec."Print on Acknowledgement")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
