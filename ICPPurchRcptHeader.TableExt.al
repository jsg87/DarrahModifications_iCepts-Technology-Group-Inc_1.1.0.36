TableExtension 50132 ICPPurchRcptHeader extends "Purch. Rcpt. Header"
{
    fields
    {
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "Receiver Comment"; Text[80])
        {
            Description = 'DE14.1';
        }
    }
}
