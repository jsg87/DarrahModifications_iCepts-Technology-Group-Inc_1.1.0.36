TableExtension 50159 ICPPaymentBuffer extends "Vendor Payment Buffer"
{
    fields
    {
        field(50000; "Vendor Name"; Text[50])
        {
            Description = 'DE19';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // 
    // //Unsupported feature: Deletion (KeyCollection) on ""Document No."(Key)".
    // 
    // key(Key1;"Document No.","Vendor Name")
    // {
    // }
    }
}
