xmlport 50000 ICPRecordLink
{
    FieldDelimiter = '<None>';
    FieldSeparator = ',';
    FileName = 'RecordLinks.txt';
    Format = VariableText;
    FormatEvaluate = Legacy;

    schema
    {
    textelement(root)
    {
    tableelement(RecordLink;
    "Record Link")
    {
    SourceTableView = where(Type=const(0));

    fieldelement(LinkID;
    RecordLink."Link ID")
    {
    }
    fieldelement(Type;
    RecordLink.Type)
    {
    }
    fieldelement(RecordID;
    RecordLink."Record ID")
    {
    }
    fieldelement(Description;
    RecordLink.Description)
    {
    }
    fieldelement(Note;
    RecordLink.URL1)
    {
    }
    fieldelement(Company;
    RecordLink.Company)
    {
    }
    fieldelement(UserID;
    RecordLink."User ID")
    {
    }
    }
    }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
    }
}
