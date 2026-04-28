PageExtension 50163 ICPInventorySetup extends "Inventory Setup"
{
    layout
    {
        addafter("Prevent Negative Inventory")
        {
            field("Allow Item Tracking Change"; Rec."Allow Item Tracking Change")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Location Mandatory")
        {
            field("Quality Assurance Location"; Rec."Quality Assurance Location")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Quality Assurance Mgr."; Rec."Quality Assurance Mgr.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Quality Assurance Tech."; Rec."Quality Assurance Tech.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
