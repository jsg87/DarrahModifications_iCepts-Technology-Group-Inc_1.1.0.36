TableExtension 50106 ICPCustLedgerEntry extends "Cust. Ledger Entry"
{
    fields
    {
        modify("External Document No.")
        {
        Caption = 'Customer PO';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Customer No.",Open,"Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"External Document No.","Posting Date")
    // {
    // }
    }
}
