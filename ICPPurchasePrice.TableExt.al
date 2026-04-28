TableExtension 50199 ICPPurchasePrice extends "Purchase Price"
{
    fields
    {
        field(50000; "Lead Time"; DateFormula)
        {
            Description = 'DE47';
        }
        field(50001; "Quote Date"; Date)
        {
            Description = 'DE47';
        }
        field(50002; "Quote No."; Code[20])
        {
            Description = 'DE47';
        }
        field(50003; "User ID"; Code[20])
        {
            Description = 'DE47';
            Editable = false;
        }
        field(50004; "Max Quantity"; Decimal)
        {
            Description = 'DE47';
        }
        field(50005; Notes; Text[80])
        {
            Description = 'DE47';
        }
    }
}
