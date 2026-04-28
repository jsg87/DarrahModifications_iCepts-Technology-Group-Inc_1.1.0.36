PageExtension 50194 ICPItemReferenceList extends "Item Reference List"
{
    layout
    {
        addafter(Description)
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
