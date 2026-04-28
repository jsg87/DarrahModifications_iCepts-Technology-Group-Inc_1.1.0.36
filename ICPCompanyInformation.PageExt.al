PageExtension 50101 ICPCompanyInformation extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field("Footer Picture"; Rec."Footer Picture")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Footer Picture';
            }
        }
        addafter("Home Page")
        {
            field("Confidential Attachment Policy"; Rec."Confidential Attachment Policy")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Confidential Attachment Policy';
            }
        }
        moveafter("Country/Region Code"; "Phone No.")
    }
    var FooterPictureExists: Boolean;
}
