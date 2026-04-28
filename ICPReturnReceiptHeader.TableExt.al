TableExtension 50197 ICPReturnReceiptHeader extends "Return Receipt Header"
{
    fields
    {
        field(50036; "Orig. Ship-to Code"; Code[10])
        {
            Description = 'DE35';
            TableRelation = "Ship-to Address".Code where("Customer No."=field("Sell-to Customer No."));
        }
        field(50037; "Orig. Ship-to Name"; Text[50])
        {
            Description = 'DE35';
        }
        field(50038; "Orig. Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
            Description = 'DE35';
        }
        field(50039; "Orig. Ship-to Address"; Text[50])
        {
            Caption = 'Ship-to Address';
            Description = 'DE35';
        }
        field(50040; "Orig. Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            Description = 'DE35';
        }
        field(50041; "Orig. Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            Description = 'DE35';
        }
        field(50042; "Orig. Ship-to Contact"; Text[50])
        {
            Caption = 'Ship-to Contact';
            Description = 'DE35';
        }
        field(50043; "Orig. Ship-to Post Code"; Code[20])
        {
            Caption = 'Ship-to ZIP Code';
            Description = 'DE35';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50044; "Orig. Ship-to County"; Text[30])
        {
            Caption = 'Ship-to State';
            Description = 'DE35';
        }
        field(50045; "Orig. Ship-to Country Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            Description = 'DE35';
            TableRelation = "Country/Region";
        }
    }
}
