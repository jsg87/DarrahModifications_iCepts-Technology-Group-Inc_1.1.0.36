Table 50008 "Item Catalog Items"
{
    fields
    {
        field(3; "Reference No."; Code[30])
        {
        }
        field(5; "Table"; Text[30])
        {
        }
        field(10; Name; Text[50])
        {
        }
        field(20; "Line No."; Integer)
        {
        }
        field(30; "Item Filter"; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; "Table", "Reference No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Filter")
        {
        }
    }
    fieldgroups
    {
    }
    var CatalogHeaderT: Record "Catalog Header";
}
