TableExtension 50157 ICPInventorySetup extends "Inventory Setup"
{
    fields
    {
        field(50000; "Allow Item Tracking Change"; Boolean)
        {
        }
        field(50001; "Quality Assurance Location"; Code[10])
        {
            Description = 'DE13';
            TableRelation = Location;
        }
        field(50002; "Quality Assurance Mgr."; Code[20])
        {
            TableRelation = User;

            trigger OnLookup()
            begin
            // BCUpgrade DRS  LoginMgt.LookupUserID("Quality Assurance Mgr."); //DE13
            end;
        }
        field(50003; "Quality Assurance Tech."; Code[20])
        {
            Description = 'DE62';

            trigger OnLookup()
            begin
            // BCUpgrade DRS  LoginMgt.LookupUserID("Quality Assurance Tech."); //DE62
            end;
        }
    }
    var LoginMgt: Codeunit "User Management";
}
