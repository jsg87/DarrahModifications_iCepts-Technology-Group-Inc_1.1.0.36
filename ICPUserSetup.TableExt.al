TableExtension 50121 ICPUserSetup extends "User Setup"
{
    fields
    {
        field(50000; "Bypass Credit Warning"; Boolean)
        {
            Description = 'DE2';
        }
        field(50001; "Edit Posted Salesperson(s)"; Boolean)
        {
            Description = 'DE3';
        }
        field(50002; "Allow remove Item Tracking"; Boolean)
        {
            Description = 'DE3';
        }
        field(50003; "Allow Unblock Item"; Boolean)
        {
            Description = 'DE15';
        }
        field(50004; "CRM-Add Cust or Vend"; Boolean)
        {
            Description = 'DE';
        }
        field(50005; Inspector; Boolean)
        {
            Description = 'DE35';
        }
        field(50006; "Allow Delete Comments"; Boolean)
        {
            Description = 'DE43.2';
        }
        field(50007; "Delete Invalid Purch. Receipts"; Boolean)
        {
            Description = 'DE60';
        }
        field(50008; "Modify Job Serial Nos."; Boolean)
        {
            Description = 'DE60';
        }
        field(50009; "Allow Edit Inv. Value Zero"; Boolean)
        {
            Description = 'DE61';
        }
        field(50010; "Allow Edit of Vendor Pay Terms"; Boolean)
        {
            Description = 'DE65';
        }
    }
    procedure CheckCommentDeletePermission()
    var
        UserSetup: Record "User Setup";
        AllowDeleteComments: Boolean;
    begin
        //DE43.2 - New Function
        if not UserSetup.Get(UserId)then begin
            AllowDeleteComments:=false;
        end
        else
        begin
            AllowDeleteComments:=UserSetup."Allow Delete Comments" end;
        if not AllowDeleteComments then begin
            Error('You are not permitted to delete comments.');
        end;
    end;
}
