TableExtension 50110 ICPItemLedgerEntry extends "Item Ledger Entry"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5700)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5700)".
        field(50000; "Adj.Comment"; Text[50])
        {
            Description = 'DE23';
        }
        field(50006; "Order Date"; Date)
        {
            Description = 'DE37';
        }
        field(50010; "Ledger Inv. No Qty Adjusted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // 
    // //Unsupported feature: Property Insertion (SumIndexFields) on ""Entry Type","Item No.","Variant Code","Source Type","Source No.","Posting Date"(Key)".
    // 
    // 
    // //Unsupported feature: Property Deletion (Enabled) on ""Serial No."(Key)".
    // 
    // key(Key1;"Job No. 2","Budget Line No.",Open)
    // {
    // SumIndexFields = Quantity,"Job Inv Cost Allocated";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Item No.","Variant Code","Lot No.","Location Code")
    // {
    // SumIndexFields = "Remaining Quantity";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Posting Date","Entry Type")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Item No.","Global Dimension 1 Code","Global Dimension 2 Code","Location Code","Variant Code","Posting Date")
    // {
    // SumIndexFields = "Remaining Quantity";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Item No.","Location Code")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key6;"Item No.","Posting Date","Entry Type","Location Code")
    // {
    // }
    }
    procedure DrillDownOnEntries(var ValueEntryT: Record "Value Entry")
    var
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        //FP
        ItemLedgEntry.Reset;
        ValueEntryT.Copyfilter("Item No.", ItemLedgEntry."Item No.");
        ValueEntryT.Copyfilter("Location Code", ItemLedgEntry."Location Code");
        ValueEntryT.Copyfilter("Variant Code", ItemLedgEntry."Variant Code");
        ValueEntryT.Copyfilter("Global Dimension 1 Code", ItemLedgEntry."Global Dimension 1 Code");
        ValueEntryT.Copyfilter("Global Dimension 2 Code", ItemLedgEntry."Global Dimension 2 Code");
        ItemLedgEntry.SetCurrentkey("Item No.", "Posting Date");
        ItemLedgEntry.SetFilter("Remaining Quantity", '<>%1', 0);
        Page.Run(0, ItemLedgEntry, "Remaining Quantity");
    end;
}
