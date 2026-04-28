TableExtension 50126 ICPSalesShipmentHeader extends "Sales Shipment Header"
{
    fields
    {
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "User Id on Make Order"; Code[50])
        {
            Editable = false;
        }
        field(50002; "Salesperson 2"; Code[20])
        {
            Description = 'DE';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(50003; "Cust. Shipping Acct. No."; Code[30])
        {
            Description = 'DE';
        }
        field(50004; "Exception Ship Method Code"; Code[10])
        {
            Description = 'DE40';
            TableRelation = "Shipment Method";
        }
        field(50005; "Exception Ship Agent Code"; Code[10])
        {
            Description = 'DE40';
            TableRelation = "Shipping Agent";
        }
        field(50006; "Exception Cust .Ship Acct No."; Code[30])
        {
            Description = 'DE40';
        }
        field(50007; "Exception Ship Agent Serv Code"; Code[10])
        {
            Description = 'DE40';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code"=field("Shipping Agent Code"));
        }
        field(50008; "Exception Shipping Time"; DateFormula)
        {
            Description = 'DE40';
        }
        field(50009; "Reason Late"; Option)
        {
            Description = 'DE40';
            OptionMembers = " ", A, B, C;
        }
        field(50010; "Web Site Order"; Boolean)
        {
        }
        field(50011; ITAR; Boolean)
        {
            Description = 'DE79';
        }
        modify("External Document No.")
        {
        Caption = 'Customer PO';
        }
        modify("Your Reference")
        {
        Caption = 'Su/Ntra. ref.';
        //Unsupported feature: Property Insertion (Description) on ""Your Reference"(Field 11)".
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Sell-to Customer No.","External Document No.")
    // {
    // }
    }
}
