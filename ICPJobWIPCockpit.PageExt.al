PageExtension 50181 ICPJobWIPCockpit extends "Job WIP Cockpit"
{
    layout
    {
        addafter(Description)
        {
            field(Status; Rec.Status)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies Job Status - Planning, Quote, Open, Completed';
            }
        }
        moveafter("WIP Warnings"; "WIP Posting Date")
        moveafter("Recog. Costs G/L Amount"; "Recog. Costs Amount Difference")
    }
}
