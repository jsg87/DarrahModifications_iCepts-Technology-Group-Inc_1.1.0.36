TableExtension 50148 ICPRequisitionLine extends "Requisition Line"
{
    fields
    {
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            Description = 'DE';
            TableRelation = "Shipment Method";
        }
        field(50002; "Requested Delivery Date"; Date)
        {
            Description = 'DE56';
        }
        field(50005; "Cross-Reference No."; Code[30])
        {
            Caption = 'Cross-Reference No.';
            Description = 'DE';
            Editable = false;

            trigger OnValidate()
            var
                ReturnedCrossRef: Record "Item Reference";
            begin
            end;
        }
        field(50006; "Unit of Measure (Cross Ref.)"; Code[10])
        {
            Caption = 'Unit of Measure (Cross Ref.)';
            Description = 'DE';
            Editable = false;
            TableRelation = if(Type=const(Item))"Item Unit of Measure".Code where("Item No."=field("No."));
        }
        field(50007; "Item Reference Type";Enum "Item Reference Type")
        {
            Caption = 'Cross-Reference Type';
            Description = 'DE';
            Editable = false;
        }
        field(50008; "Cross-Reference Type No."; Code[30])
        {
            Caption = 'Cross-Reference Type No.';
            Description = 'DE';
            Editable = false;
        }
        modify("No.")
        {
        TableRelation = if(Type=const("Resource"))"Resource";
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Job No.","No.","Job Contract Entry No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Worksheet Template Name","Journal Batch Name","Vendor No.","Sell-to Customer No.","Location Code","Ship-to Code","Order Address Code","Currency Code")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Worksheet Template Name","Journal Batch Name","Planning Line Origin","Replenishment System")
    // {
    // SumIndexFields = "Cost Amount";
    // }
    }
}
