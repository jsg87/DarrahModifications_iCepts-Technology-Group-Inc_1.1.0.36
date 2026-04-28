Page 50039 "UPS Viewing Shipments"
{
    PageType = List;
    SourceTable = UPSViewingTable;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Shipment_No; Rec.Shipment_No)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field(Ship_To_Company_Name; Rec.Ship_To_Company_Name)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_Contact_Name; Rec.Ship_To_Contact_Name)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_Address; Rec.Ship_To_Address)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_Address_2; Rec.Ship_To_Address_2)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_City; Rec.Ship_To_City)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_State; Rec.Ship_To_State)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_Zip; Rec.Ship_To_Zip)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Ship_To_Country; Rec.Ship_To_Country)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Shipment_Bill_Method; Rec.Shipment_Bill_Method)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Shipping_Agent; Rec.Shipping_Agent)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Shipping_Service; Rec.Shipping_Service)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Customer_PO_No; Rec.Customer_PO_No)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Customer_UPS_Account; Rec.Customer_UPS_Account)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Sales_Order_No; Rec.Sales_Order_No)
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
    }
}
