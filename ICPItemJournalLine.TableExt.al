TableExtension 50120 ICPItemJournalLine extends "Item Journal Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5700)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5700)".
        //Unsupported feature: Code Modification on ""Item No."(Field 3).OnValidate".
        field(50000; "Serial No. Item"; Boolean)
        {
            Editable = true;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if "Serial No. Item" <> xRec."Serial No. Item" then if "Serial No. Item" = false then if Item.Get("Item No.")then begin
                            Item.Validate("Item Tracking Code", ''); // validate will check for item ledger entries
                            Item.Validate("Serial Nos.", '');
                            Item.Modify();
                        end;
            end;
        }
        field(50001; "Salesperson 2 Code"; Code[10])
        {
            Description = 'DE12.1';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50002; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE12.1';
        }
        field(50003; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE12.1';
        }
        field(50004; "Salesperson 1 Code"; Code[10])
        {
            Description = 'DE12.1';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50005; "Adj. Comment"; Text[50])
        {
            Description = 'DE23';
        }
    }
}
