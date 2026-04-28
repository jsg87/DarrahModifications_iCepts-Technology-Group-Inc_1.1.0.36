TableExtension 50189 ITGBomComponent extends "BOM Component"
{
    fields
    {
        field(50000; "MFG Notes"; Text[250]) //RFM10542
        {
            Caption = 'MFG Notes';
            DataClassification = ToBeClassified;
        }
        modify("Position") //A01417
        {
        Caption = 'Component Ref';
        }
    }
}
