PageExtension 50159 ICPPhysInventoryJournal extends "Phys. Inventory Journal"
{
    actions
    {
        addfirst(reporting)
        {
            action("Phys Inventory Count")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Physical Inventory Count';
                RunObject = Report "Physical Inventory Count";
            }
        }
    }
}
