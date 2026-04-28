TableExtension 50163 ICPJobqueueEntry extends "Job Queue Entry"
{
    fields
    {
        field(50000; "Send Email on Error"; Boolean)
        {
            Description = 'JQ 6.2';
        }
        field(50001; "Send Email on Success"; Boolean)
        {
            Description = 'JQ 6.2';
        }
        field(50002; "Job Name"; Text[30])
        {
            Description = 'JQ 6.2';
        }
    }
}
