table 50021 ITGMassBomComponentAudit
{
    /*
    iCepts WRW 02/07/25 - RFM10563 Mass BOM Component Item Replacement
    */
    Caption = 'Mass BOM Component Replacement Audit';
    DrillDownPageID = "ITGMassBOMComponentAuditList";
    LookupPageID = "ITGMassBOMComponentAuditList";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; "Parent Item No."; Code[20])
        {
            Caption = 'Parent Item No.';
            NotBlank = true;
            TableRelation = Item where(Type=const(Inventory));
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Type;Enum "BOM Component Type")
        {
            Caption = 'Type';

            trigger OnValidate()
            begin
                "No.":='';
                "Variant Code":='';
            end;
        }
        field(5; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if(Type=const(Item))Item where(Type=filter(Inventory|"Non-Inventory"))
            else if(Type=const(Resource))Resource;
        }
        field(6; "Assembly BOM"; Boolean)
        {
            CalcFormula = exist("BOM Component" where("Parent Item No."=field("No.")));
            Caption = 'Assembly BOM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = if(Type=const(Item))"Item Unit of Measure".Code where("Item No."=field("No."))
            else if(Type=const(Resource))"Resource Unit of Measure".Code where("Resource No."=field("No."));
        }
        field(9; "Quantity per"; Decimal)
        {
            Caption = 'Quantity per';
            DecimalPlaces = 0: 5;
            MinValue = 0;
        }
        field(10; Position; Code[10])
        {
            Caption = 'Component Ref';
        }
        field(11; "Position 2"; Code[10])
        {
            Caption = 'Position 2';
        }
        field(12; "Position 3"; Code[10])
        {
            Caption = 'Position 3';
        }
        field(13; "Machine No."; Code[10])
        {
            Caption = 'Machine No.';
        }
        field(14; "Lead-Time Offset"; DateFormula)
        {
            Caption = 'Lead-Time Offset';
        }
        field(15; "BOM Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No."=field("Parent Item No.")));
            Caption = 'BOM Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Resource Usage Type"; Option)
        {
            Caption = 'Resource Usage Type';
            OptionCaption = 'Direct,Fixed';
            OptionMembers = Direct, "Fixed";
        }
        field(5402; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = if(Type=const(Item))"Item Variant".Code where("Item No."=field("No."));
        }
        field(5900; "Installed in Line No."; Integer)
        {
            Caption = 'Installed in Line No.';
        }
        field(5901; "Installed in Item No."; Code[20])
        {
            Caption = 'Installed in Item No.';
            TableRelation = if(Type=const(Item))Item;
        }
        field(50000; "MFG Notes"; Text[250])
        {
            Caption = 'MFG Notes';
            Editable = false;
        }
        field(50001; "Replacement No."; Code[20])
        {
            Caption = 'Replacement No.';
            Editable = false;
        }
        field(50002; "Replacement No. Description"; Text[100])
        {
            Caption = 'Replacement No. Description';
            Editable = false;
        }
        field(50010; "User ID"; Code[50])
        {
            Caption = 'User ID';
            Editable = false;
        }
        field(50011; "Date/Time Stamp"; DateTime)
        {
            Caption = 'Date/Time Stamp';
            Editable = false;
        }
    }
    keys
    {
        Key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Parent Item No.", "Line No.")
        {
        }
        key(Key3; Type, "No.")
        {
        }
        key(Key4; Type, "Replacement No.")
        {
        }
    }
    fieldgroups
    {
    }
}
