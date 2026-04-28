pageextension 50246 ITGAssemblyBOM extends "Assembly BOM"
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; Item."Description 2") //RFM10542
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Description 2';
                Editable = true;
                ToolTip = 'Specifies the assigned Item Description 2';
            }
            field("Eng. Description"; Item."Eng. Description") //RFM10542
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Eng. Description';
                Editable = true;
                ToolTip = 'Specifies the assigned Item Eng. Description';
            }
        }
        addafter(Position)
        {
            field("MFG Notes"; Rec."MFG Notes") //RFM10542
            {
                ApplicationArea = Basic, Suite;
                Caption = 'MFG Notes';
                Editable = true;
                ToolTip = 'Specifies the assigned MFG Notes';
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Item.Init();
        if Item.get(rec."No.")then;
    End;
    var Item: Record Item;
}
