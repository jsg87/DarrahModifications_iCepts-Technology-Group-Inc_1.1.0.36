TableExtension 50165 ICPJobPlanningLine extends "Job Planning Line"
{
    fields
    {
        /* modify(Status)
        {
            //Unsupported feature: Property Modification (InitValue) on "Status(Field 1048)".
            OptionCaption = 'Planning,Quote,Open,Completed';
            //Unsupported feature: Property Modification (OptionString) on "Status(Field 1048)".
        }
         */
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
        }
        field(50001; "Drawing Location"; Code[20])
        {
            Description = 'DE';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // 
    // //Unsupported feature: Deletion (KeyCollection) on ""Job No.","Job Task No.","Contract Line","Planning Date"(Key)".
    // 
    // key(Key1;"Job No.","Job Task No.","Schedule Line","Planning Date","Cost Category")
    // {
    // SumIndexFields = "Quantity (Base)","Total Cost (LCY)","Total Price (LCY)","Line Amount (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Job No.","Job Task No.","Contract Line","Planning Date","Qty Per Unit")
    // {
    // SumIndexFields = "Total Price (LCY)","Total Cost (LCY)","Line Amount (LCY)","Remaining Total Cost (LCY)","Remaining Line Amount (LCY)","Total Cost","Line Amount";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;Type,"No.","Schedule Line","Cost Category")
    // {
    // SumIndexFields = Quantity,"Quantity (Base)","Outstanding Qty";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Person Responsible","Cost Category","Job Project No.","Bill-to Customer No.","Global Dimension 1 Code","Global Dimension 2 Code","Schedule Line")
    // {
    // SumIndexFields = "Line Amount (LCY)","Total Cost (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Person Responsible","Cost Category","Job Project No.","Bill-to Customer No.","Global Dimension 1 Code","Global Dimension 2 Code","Contract Line")
    // {
    // SumIndexFields = "Line Amount (LCY)","Total Cost (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key6;"Job No.","Job Task No.",Type,"No.","Line Type","Fixed Cost")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Job No.","Job Task No.","BOM Level","Schedule Line","Line No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key8;"Master Job No.","Job No.","Cost Category","Schedule Line","Planning Date",Ignore)
    // {
    // SumIndexFields = "Line Amount (LCY)","Total Cost (LCY)","Total Price (LCY)","Line Discount Amount (LCY)",Quantity,"Quantity (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key9;"Master Job No.","Job No.","Cost Category","Schedule Line","Planning Date","In Production")
    // {
    // SumIndexFields = "Line Amount (LCY)","Total Cost (LCY)","Total Price (LCY)","Line Discount Amount (LCY)",Quantity,"Quantity (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key10;"Master Job No.","Job No.","Job Task No.","Cost Category","Schedule Line","Planning Date",Ignore)
    // {
    // SumIndexFields = "Line Amount (LCY)","Total Cost (LCY)","Total Price (LCY)","Line Discount Amount (LCY)",Quantity,"Quantity (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key11;Type,"No.",Status,Ignore,"Location Code","Planning Date","Schedule Line","Outstanding Qty")
    // {
    // SumIndexFields = "Quantity (Base)",Quantity,"Outstanding Qty";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key12;Type,"No.",Status,Ignore,"Location Code","Planning Date","Schedule Line","Outstanding Qty (Base)")
    // {
    // SumIndexFields = "Outstanding Qty",Quantity,"Quantity (Base)","Outstanding Qty (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key13;"Schedule Line","Job No.","Master Job No.")
    // {
    // SumIndexFields = Quantity,"Quantity (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key14;"Schedule Line",Type,"No.","Unit of Measure Code","Location Code","Variant Code")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key15;"Master Job No.","Job No.","Job Task No.","Contract Line","Qty Per Unit")
    // {
    // SumIndexFields = "Total Price (LCY)","Line Amount (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key16;"Master Job No.","Job No.","Job Task No.","Schedule Line")
    // {
    // SumIndexFields = "Total Price (LCY)","Total Cost (LCY)","Line Amount (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key17;Type,"No.",Status,Ignore,"Location Code","Variant Code","Planning Date","Schedule Line","Outstanding Qty")
    // {
    // SumIndexFields = "Outstanding Qty",Quantity,"Quantity (Base)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key18;Type,"No.","Line Type","Fixed Cost")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key19;"Schedule Line","Job Project No.","Person Responsible","Bill-to Customer No.","Global Dimension 1 Code","Global Dimension 2 Code","Planning Date")
    // {
    // SumIndexFields = "Total Cost","Total Cost (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key20;"Job No.","Job Task No.","Contract Line","Qty Per Unit","Planning Date")
    // {
    // SumIndexFields = "Line Amount (LCY)","Total Price (LCY)","Total Cost (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key21;"Job No.","Job Task No.","Attached To Line No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key22;"Planning Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key23;"Phase Code","Job No.")
    // {
    // SumIndexFields = "Total Cost","Total Cost (LCY)";
    // }
    }
}
