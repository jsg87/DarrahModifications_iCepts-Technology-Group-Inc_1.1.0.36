PageExtension 50132 ICPAccountSchedule extends "Account Schedule"
{
    actions
    {
        //Unsupported feature: Property Modification (Name) on "Print(Action 22)".
        //Unsupported feature: Property Insertion (Visible) on "Print(Action 22)".
        addLast("F&unctions")
        {
            action(ICPPrint)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AccSchedName: Record "Acc. Schedule Name";
                    AccSched: Report "Account Schedule 2";
                    FinancialReport: Record "Financial Report";
                begin
                    AccSchedName.Get(GetAccSchedName());
                    FinancialReport.Get(AccSchedName.Name);
                    AccSched.SetAccSchedName(AccSchedName.Name);
                    if FinancialReport."Financial Report Column Group" <> '' then AccSched.SetColumnLayoutName(FinancialReport."Financial Report Column Group");
                    AccSched.Run;
                end;
            }
        }
    }
}
