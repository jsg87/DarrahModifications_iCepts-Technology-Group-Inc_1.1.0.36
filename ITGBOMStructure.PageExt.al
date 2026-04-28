pageextension 50247 ITGBOMStructure extends "Bom Structure"
{
    layout
    {
        addafter("Replenishment System")
        {
            field("Component Ref"; Rec."Component Ref") //RFM10543
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Component Ref';
                Editable = false;
                ToolTip = 'Specifies the assigned Component Reference';
            }
            field("MFG Notes"; Rec."MFG Notes") //RFM10543
            {
                ApplicationArea = Basic, Suite;
                Caption = 'MFG Notes';
                Editable = false;
                ToolTip = 'Specifies the assigned MFG Notes';
            }
        }
    }
}
