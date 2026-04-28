Table 50010 "Rlshp. Mgt. Addnl Comment Line"
{
    // DE45 - Oct 21 2013 Jane Feger.  New table created for Saleperson Contact Comment Report
    Caption = 'Rlshp. Mgt. Comment Line';
    DrillDownPageID = "Rlshp. Mgt. Comment List";
    LookupPageID = "Rlshp. Mgt. Comment List";

    fields
    {
        field(10; "Table Name"; Option)
        {
            Caption = 'Table Name';
            OptionCaption = 'Contact,Campaign,To-do,Web Source,Sales Cycle,Sales Cycle Stage,Opportunity';
            OptionMembers = Contact, Campaign, "To-do", "Web Source", "Sales Cycle", "Sales Cycle Stage", Opportunity;
        }
        field(20; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if("Table Name"=const(Contact))Contact
            else if("Table Name"=const(Campaign))Campaign
            else if("Table Name"=const("To-do"))"To-do"
            else if("Table Name"=const("Web Source"))"Web Source"
            else if("Table Name"=const("Sales Cycle"))"Sales Cycle"
            else if("Table Name"=const("Sales Cycle Stage"))"Sales Cycle Stage"
            else if("Table Name"=const(Opportunity))Opportunity;
        }
        field(30; "Sub No."; Integer)
        {
            Caption = 'Sub No.';
            TableRelation = if("Table Name"=const("Sales Cycle Stage"))"Sales Cycle Stage".Stage where("Sales Cycle Code"=field("No."));
        }
        field(40; "Parent Line No."; Integer)
        {
            Caption = 'Parent Line No.';
        }
        field(50; "Line No."; Integer)
        {
        }
        field(60; Date; Date)
        {
            Caption = 'Date';
        }
        field(70; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(80; Comment; Text[80])
        {
            Caption = 'Comment';
        }
        field(90; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(100; "User ID"; Code[20])
        {
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Table Name", "No.", "Sub No.", "Parent Line No.", "Line No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
    trigger OnDelete()
    begin
        //SearchManagement.DeleteCommentDetails("No.","Line No.");
        if "Table Name" = "table name"::Contact then begin
            UserSetup.CheckCommentDeletePermission;
        end;
    end;
    trigger OnInsert()
    begin
    //SearchManagement.ParseComments(Rec,FALSE);
    end;
    trigger OnModify()
    begin
        "Last Date Modified":=Today;
    //SearchManagement.ParseComments(Rec,FALSE);
    end;
    var SearchManagement: Codeunit "Interaction Mgt.";
    UserSetup: Record "User Setup";
    procedure SetUpNewLine()
    var
        RMSubCommentLine: Record "Rlshp. Mgt. Addnl Comment Line";
    begin
        RMSubCommentLine.SetRange("Table Name", "Table Name");
        RMSubCommentLine.SetRange("No.", "No.");
        RMSubCommentLine.SetRange("Sub No.", "Sub No.");
        RMSubCommentLine.SetRange("Parent Line No.", "Parent Line No.");
        RMSubCommentLine.SetRange(Date, WorkDate);
        if not RMSubCommentLine.Find('-')then Date:=WorkDate;
        "User ID":=UserId; //DE43
    end;
}
