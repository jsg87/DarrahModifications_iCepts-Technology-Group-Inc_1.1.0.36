TableExtension 50168 ICPRlshpMgtCommentLine extends "Rlshp. Mgt. Comment Line"
{
    fields
    {
        field(50000; "User ID"; Code[20])
        {
            Description = 'DE43';
            Editable = false;
        }
        field(50001; "Salesperson Code"; Code[10])
        {
            Description = 'DE45 - Not Maintained - used as temp field in SP Contact Comments report';
        }
        field(50002; "Contact Type"; Option)
        {
            Description = 'DE45 - Not Maintained - used as temp field in SP Contact Comments report';
            OptionCaption = 'Company,Person';
            OptionMembers = Company, Person;
        }
        field(50003; "Contact Name"; Text[50])
        {
            Description = 'DE45 - Not Maintained - used as temp field in SP Contact Comments report';
        }
        field(50004; "Company No."; Code[20])
        {
            Description = 'DE45 - Not Maintained - used as temp field in SP Contact Comments report';
        }
        field(50005; "Company Name"; Text[50])
        {
            Description = 'DE45 - Not Maintained - used as temp field in SP Contact Comments report';
        }
        field(50006; Linked; Boolean)
        {
            Description = 'DE45 - Not Maintained - used as temp field in SP Contact Comments report';
        }
        field(60010; Data; Blob)
        {
            Description = 'AL';
        }
        field(60011; "Created By"; Code[20])
        {
        }
        field(60012; "Modified By"; Code[20])
        {
        }
        field(60013; "Related to"; Integer)
        {
        }
    }
}
