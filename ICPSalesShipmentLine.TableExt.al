TableExtension 50127 ICPSalesShipmentLine extends "Sales Shipment Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Modification (Name) on ""Promised Delivery Date"(Field 5791)".
        //Unsupported feature: Property Insertion (Description) on ""Promised Delivery Date"(Field 5791)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
        }
        field(50026; "Print Comment on Invoice"; Boolean)
        {
            Description = 'DE17';

            trigger OnValidate()
            begin
                //DE17 START
                if "Print Comment on Invoice" then if "No." <> '' then Error(DE17Text001);
            //DE17 FINISH
            end;
        }
        field(50035; "Requested Shipment Date"; Date)
        {
            Description = 'DE34';
            Editable = false;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Posting Date")
    // {
    // }
    }
    var DE17Text001: label 'Error - This field should only be checked for comment lines';
}
