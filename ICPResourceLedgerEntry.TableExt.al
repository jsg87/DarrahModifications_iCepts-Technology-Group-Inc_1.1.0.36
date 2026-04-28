TableExtension 50141 ICPResourceLedgerEntry extends "Res. Ledger Entry"
{
    fields
    {
        field(50000; "Posted Sales Account"; Code[20])
        {
            Description = 'DE41';
            TableRelation = "G/L Account";
        }
        field(50001; "Include in Sales"; Boolean)
        {
            Description = 'DE41';
        }
        field(50002; "Document Line No."; Integer)
        {
            Description = 'DE41';
        }
        field(50003; "Salesperson 1 Code"; Code[10])
        {
            Description = 'DE41';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50004; "Salesperson 2 Code"; Code[10])
        {
            Description = 'DE41';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50005; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE41';
        }
        field(50006; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE41';
        }
        field(50007; "Discount Amount"; Decimal)
        {
            Description = 'DE41';
        }
        field(50008; "Document Type"; Option)
        {
            Description = 'DE41';
            OptionCaption = ' ,Sales Shipment,Sales Invoice,Sales Return Receipt,Sales Credit Memo,Purchase Receipt,Purchase Invoice,Purchase Return Shipment,Purchase Credit Memo,Transfer Shipment,Transfer Receipt,Service Shipment,Service Invoice,Service Credit Memo';
            OptionMembers = " ", "Sales Shipment", "Sales Invoice", "Sales Return Receipt", "Sales Credit Memo", "Purchase Receipt", "Purchase Invoice", "Purchase Return Shipment", "Purchase Credit Memo", "Transfer Shipment", "Transfer Receipt", "Service Shipment", "Service Invoice", "Service Credit Memo";
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Posting Date","Salesperson 1 Code","Salesperson 2 Code","Include in Sales")
    // {
    // }
    }
}
