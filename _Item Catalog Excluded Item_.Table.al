Table 50006 "Item Catalog Excluded Item"
{
    fields
    {
        field(3; "Reference No."; Code[30])
        {
        }
        field(5; "Table"; Text[30])
        {
        }
        field(10; "Line No."; Integer)
        {
        }
        field(20; "Item No."; Code[20])
        {
            TableRelation = Item."No.";
        }
        field(30; Description; Text[30])
        {
            CalcFormula = lookup(Item.Description where("No."=field("Item No.")));
            Description = 'FlowField Lookup to Item Table';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Gen. Prod. Posting Group"; Code[10])
        {
            CalcFormula = lookup(Item."Gen. Prod. Posting Group" where("No."=field("Item No.")));
            Description = 'FlowField Lookup to Item Table';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {
        key(Key1; "Table", "Reference No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.")
        {
        }
    }
    fieldgroups
    {
    }
    var CatalogHeaderT: Record "Catalog Header";
}
