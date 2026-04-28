PageExtension 50158 ICPBankAccountList extends "Bank Account List"
{
    actions
    {
        addafter("Check Details")
        {
            action("Check Details By Vendor")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Check Details By Vendor';
                Image = "Report";

                trigger OnAction()
                begin
                    Report.Run(50060, true, true, Rec);
                end;
            }
        }
    }
}
