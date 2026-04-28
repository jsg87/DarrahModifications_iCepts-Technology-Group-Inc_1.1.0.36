PageExtension 50135 ICPUserSetup extends "User Setup"
{
    layout
    {
        addafter(Email)
        {
            field("Allow remove Item Tracking"; Rec."Allow remove Item Tracking")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Bypass Credit Warning"; Rec."Bypass Credit Warning")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Edit Posted Salesperson(s)"; Rec."Edit Posted Salesperson(s)")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Allow Unblock Item"; Rec."Allow Unblock Item")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Allow Delete Comments"; Rec."Allow Delete Comments")
            {
                ApplicationArea = Basic, Suite;
            }
            field("CRM-Add Cust or Vend"; Rec."CRM-Add Cust or Vend")
            {
                ApplicationArea = Basic, Suite;
            }
            field(Inspector; Rec.Inspector)
            {
                ApplicationArea = Basic, Suite;
            }
            field("Delete Invalid Purch. Receipts"; Rec."Delete Invalid Purch. Receipts")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Modify Job Serial Nos."; Rec."Modify Job Serial Nos.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Allow Edit Inv. Value Zero"; Rec."Allow Edit Inv. Value Zero")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Allow Edit of Vendor Pay Terms"; Rec."Allow Edit of Vendor Pay Terms")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
