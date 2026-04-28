TableExtension 50118 ICPCompanyInformation extends "Company Information"
{
    fields
    {
        field(50000; "Footer Picture"; Blob)
        {
            Caption = 'Footer Picture';
            SubType = Bitmap;
        }
        field(50010; "Confidential Attachment Policy"; Option)
        {
            Description = 'DE21';
            OptionMembers = "Not Allowed", , Ask, Allow;
        }
        field(50011; "Current Day Sales"; Decimal)
        {
            Description = 'DE42';
        }
        field(50012; "Current Day Credit Memos"; Decimal)
        {
            Description = 'DE42';
        }
        field(50013; "Total Current Day"; Decimal)
        {
            Description = 'DE42';
        }
        field(50014; "Month to Date Sales"; Decimal)
        {
            Description = 'DE42';
        }
        field(50015; "Month to Date Credit Memos"; Decimal)
        {
            Description = 'DE42';
        }
        field(50016; "Total Month Sales"; Decimal)
        {
            Description = 'DE42';
        }
        field(50017; "Year to Date Sales"; Decimal)
        {
            Description = 'DE42';
        }
        field(50018; "Today's Bookings"; Decimal)
        {
            Description = 'DE42';
        }
        field(50019; "MTD Bookings"; Decimal)
        {
            Description = 'DE42';
        }
        field(50020; "Last Updated"; Date)
        {
            Description = 'DE42';
        }
    }
}
