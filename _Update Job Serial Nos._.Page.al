Page 50041 "Update Job Serial Nos."
{
    // DE60 Mar 31 2016 Jane Feger - Created this page to allow change of Job Serial No.
    Editable = true;
    PageType = List;
    SourceTable = "Job Serial Nos.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job No."; Rec."Job No.")
                {
                    ApplicationArea = Basic, Suite;
                    Enabled = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = AllowEditSerialNo;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field("Serial No. Allocated"; Rec."Serial No. Allocated")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                }
            }
        }
    }
    actions
    {
    }
    trigger OnAfterGetRecord()
    begin
        if AllowEditSerialNoEdit then begin
            if Rec."Serial No. Allocated" or Rec.Posted then AllowEditSerialNo:=false
            else
                AllowEditSerialNo:=true;
        end
        else
            AllowEditSerialNo:=false;
    end;
    trigger OnOpenPage()
    begin
        if UserSetup.Get(UserId)then begin
            if UserSetup."Modify Job Serial Nos." then AllowEditSerialNoEdit:=true
            else
                AllowEditSerialNoEdit:=false;
        end
        else
            AllowEditSerialNoEdit:=false;
    end;
    var[InDataSet]
    AllowEditSerialNo: Boolean;
    UserSetup: Record "User Setup";
    [InDataSet]
    AllowEditSerialNoEdit: Boolean;
}
