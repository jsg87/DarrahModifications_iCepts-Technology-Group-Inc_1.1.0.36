TableExtension 50190 ITGBomBuffer extends "BOM Buffer"
{
    fields
    {
        field(50000; "MFG Notes"; Text[250]) //RFM10543
        {
            Caption = 'MFG Notes';
            DataClassification = ToBeClassified;
        }
        field(50001; "Component Ref"; Code[10]) //RFM10543
        {
            Caption = 'Component Ref';
            DataClassification = ToBeClassified;
        }
    }
}
