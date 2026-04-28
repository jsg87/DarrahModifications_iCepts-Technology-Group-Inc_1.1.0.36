PageExtension 50205 ICPServiceQuoteSubform extends "Service Quote Subform"
{
    actions
    {
        addafter("Service Item &Log")
        {
            action(ServiceItemNotes)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pop-&Up Notes Service Item';
            }
            action(ItemNotes)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pop-Up &Notes Item No.';
            }
        }
    }
}
