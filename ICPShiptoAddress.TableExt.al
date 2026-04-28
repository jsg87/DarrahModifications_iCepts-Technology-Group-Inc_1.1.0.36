TableExtension 50147 ICPShiptoAddress extends "Ship-to Address"
{
    fields
    {
        field(50000; "Salesperson 1"; Code[20])
        {
            Description = 'DE';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(50001; "Salesperson 2"; Code[20])
        {
            Description = 'DE';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(50002; Territory; Code[3])
        {
            Description = 'DE';
        }
    }
}
