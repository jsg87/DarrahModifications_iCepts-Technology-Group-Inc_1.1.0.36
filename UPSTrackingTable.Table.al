Table 50018 UPSTrackingTable
{
    DataPerCompany = false;

    fields
    {
        field(1; Void_Indicator; Boolean)
        {
        }
        field(2; Shipment_No; Code[20])
        {
        }
        field(3; Tracking_No; Code[50])
        {
        }
        field(10; Shipment_Cost; Text[50])
        {
        }
        field(11; Weight; Text[50])
        {
        }
        field(12; Customer_PO_No; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; Void_Indicator, Shipment_No, Tracking_No)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
