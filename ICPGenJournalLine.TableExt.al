TableExtension 50119 ICPGenJournalLine extends "Gen. Journal Line"
{
    fields
    {
        field(50000; "Account Name"; Text[50])
        {
            Description = 'DE';
            Editable = false;
        }
    }
    keys
    {
        // Unsupported feature: Key containing base fields
        // key(Key1;"Job No.")
        // {
        // }
        key(Key2; "Account Name")
        {
        }
    }
}
