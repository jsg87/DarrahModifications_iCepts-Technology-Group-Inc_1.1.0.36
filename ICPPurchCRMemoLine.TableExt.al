TableExtension 50137 ICPPurchCRMemoLine extends "Purch. Cr. Memo Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".
        //Unsupported feature: Property Insertion (Description) on ""Vendor Item No."(Field 70)".
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
        }
        /* modify(Type)
        {
            OptionCaption = ' ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)';
            //Unsupported feature: Property Modification (OptionString) on "Type(Field 5)".
        }
        */
        modify("No.")
        {
        TableRelation = if(Type=const("G/L Account"))"G/L Account"
        else if(Type=const(Item))Item
        else if(Type=const("Fixed Asset"))"Fixed Asset"
        else if(Type=const("Charge (Item)"))"Item Charge"
        else if(Type=const(Resource))Resource;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key2;"Buy-from Vendor No.",Type,"No.","Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Posting Date","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code")
    // {
    // SumIndexFields = Amount;
    // }
    }
}
