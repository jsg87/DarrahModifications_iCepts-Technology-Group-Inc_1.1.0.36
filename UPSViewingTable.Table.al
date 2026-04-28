Table 50017 UPSViewingTable
{
    DataPerCompany = false;

    fields
    {
        field(1; Shipment_No; Code[20])
        {
        }
        field(2; Ship_To_Company_Name; Text[50])
        {
        }
        field(3; Ship_To_Contact_Name; Text[50])
        {
        }
        field(4; Ship_To_Address; Text[50])
        {
        }
        field(5; Ship_To_Address_2; Text[50])
        {
        }
        field(6; Ship_To_City; Text[50])
        {
        }
        field(7; Ship_To_State; Code[2])
        {
        }
        field(8; Ship_To_Zip; Text[50])
        {
        }
        field(9; Ship_To_Country; Code[2])
        {
        }
        field(10; Shipment_Bill_Method; Code[10])
        {
            Description = 'translate to UPS codes';
        }
        field(11; Shipping_Agent; Code[3])
        {
            Description = 'constant UPS';
        }
        field(12; Shipping_Service; Text[30])
        {
            Description = 'translate to UPS codes';
        }
        field(13; Customer_PO_No; Code[50])
        {
            Description = 'external doc no.';
        }
        field(14; Sales_Order_No; Code[20])
        {
        }
        field(15; Customer_UPS_Account; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; Shipment_No)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
