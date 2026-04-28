Table 50009 "Item Catalog Fields"
{
    fields
    {
        field(5; "Table"; Text[30])
        {
        }
        field(10; "Reference No."; Code[30])
        {
        }
        field(20; "Line No."; Integer)
        {
        }
        field(30; "Export Order"; Integer)
        {
        }
        field(40; FieldID; Integer)
        {
            trigger OnLookup()
            begin
                FieldT.SetRange(FieldT.TableNo, 27); //Use the Item Table
                //FieldT.SETFILTER(Class,'Normal');
                FieldT.SetFilter(Type, '%1|%2|%3|%4|%5|%6|%7', FieldT.Type::Text, FieldT.Type::Code, FieldT.Type::Decimal, FieldT.Type::Integer, FieldT.Type::Date, FieldT.Type::Option, FieldT.Type::Boolean);
                FieldT.SetFilter(Class, '%1|%2', FieldT.Class::Normal, FieldT.Class::FlowField);
                if Page.RunModal(Page::"Available Field Selection Page", FieldT) = Action::LookupOK then begin
                    FieldID:=FieldT."No.";
                    "Field Name":=FieldT.FieldName;
                    "Field Caption":=FieldT."Field Caption";
                    "Field Type":=Format(FieldT.Type);
                    "Field Len":=FieldT.Len;
                    "Export Field Type":=Format(FieldT.Type);
                    "Field Class":=Format(FieldT.Class);
                    if("Export Field Type" = 'Date') or ("Export Field Type" = 'Option') or ("Export Field Type" = 'Boolean')then "Export Field Type":='Text'; //Force Export Field Type to Text for these field types
                //MODIFY(FALSE);
                end;
            end;
        }
        field(50; "Field Name"; Text[80])
        {
        }
        field(60; "Field Caption"; Text[80])
        {
        }
        field(70; "Field Type"; Text[80])
        {
        }
        field(75; "Field Len"; Integer)
        {
        }
        field(80; "Field Class"; Text[80])
        {
        }
        field(90; "Export Field Type"; Text[80])
        {
        }
        field(100; "Format String"; Text[80])
        {
        }
        field(110; Formula; Text[80])
        {
        }
        field(120; Special; Boolean)
        {
        }
        field(130; Comment; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Table", "Reference No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Export Order")
        {
        }
    }
    fieldgroups
    {
    }
    var CatalogHeaderT: Record "Catalog Header";
    FieldT: Record "Field";
}
