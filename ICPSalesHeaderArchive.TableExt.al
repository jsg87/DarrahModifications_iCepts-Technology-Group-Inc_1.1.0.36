TableExtension 50172 ICPSalesHeaderArchive extends "Sales Header Archive"
{
    fields
    {
        field(50046; "Sales Quote Closed"; Boolean)
        {
            Description = 'DE46';
        }
        field(50047; "Order Received"; Boolean)
        {
            Description = 'DE46';
        }
        modify("External Document No.")
        {
        Caption = 'Customer PO';
        //Unsupported feature: Property Insertion (Description) on ""External Document No."(Field 100)".
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Order Date")
    // {
    // }
    }
}
