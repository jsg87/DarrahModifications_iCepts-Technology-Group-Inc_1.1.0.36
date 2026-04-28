Table 50002 "Coded Items"
{
    DrillDownPageID = "Accounting Assistant";
    LookupPageID = "Accounting Assistant";

    fields
    {
        field(10; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(11; "Item No."; Code[20])
        {
            TableRelation = Item;

            trigger OnValidate()
            begin
                if Item.Get("Item No.")then Description:=Item.Description;
            end;
        }
        field(12; Description; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; "Code", "Item No.")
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
    trigger OnInsert()
    begin
        CodedItems.SetRange(Code, Code);
        NoRecs:=CodedItems.Count;
        if NoRecs > 6 then Error(Text001);
    end;
    var Item: Record Item;
    CodedItems: Record "Coded Items";
    NoRecs: Integer;
    Text001: label 'Only 7 entries are allowed per code.  You have surpassed the limit.  Press Esc to discard changes.';
}
