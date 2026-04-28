PageExtension 50155 ICPResCapacityEntries extends "Res. Capacity Entries"
{
    layout
    {
        modify(Date)
        {
            Editable = false;
        }
        modify("Resource No.")
        {
            Editable = false;
        }
        modify("Resource Group No.")
        {
            Editable = false;
        }
        modify(Capacity)
        {
            Editable = false;
        }
        modify("Entry No.")
        {
            Editable = false;
        }
        addafter("Entry No.")
        {
            field(Time; Time)
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    var
//Unsupported feature: Property Deletion (Editable).
}
