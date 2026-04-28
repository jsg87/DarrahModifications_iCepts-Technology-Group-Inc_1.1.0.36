PageExtension 50177 ICPJobQueueEntryCard extends "Job Queue Entry Card"
{
    layout
    {
        addfirst(General)
        {
            field("Job Name"; Rec."Job Name")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Status)
        {
            field("Send Email on Error"; Rec."Send Email on Error")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Send Email on Success"; Rec."Send Email on Success")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    actions
    {
        addafter(Restart)
        {
            action("<Action1240070004>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'View Log Entries';
                RunObject = Page "Job Queue Log Entries";
                RunPageLink = ID=field(ID);
                RunPageMode = View;
            }
        }
    }
}
