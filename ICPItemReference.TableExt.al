TableExtension 50201 ICPItemReference extends "Item Reference"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 6)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 6)".
        field(50000; "Print on Shipment"; Boolean)
        {
            Description = 'DE51';
        }
        field(50001; "Print on Invoice"; Boolean)
        {
            Description = 'DE51';
        }
        field(50002; "Print on Acknowledgement"; Boolean)
        {
            Description = 'DE51';
        }
    }
}
