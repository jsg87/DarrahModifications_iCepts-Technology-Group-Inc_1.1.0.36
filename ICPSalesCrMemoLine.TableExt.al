TableExtension 50131 ICPSalesCrMemoLine extends "Sales Cr.Memo Line"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
        }
        field(50020; "Salesperson 1 Code"; Code[10])
        {
            Description = 'DE3';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
                //DE3 begin
                if "Salesperson 1 Code" <> xRec."Salesperson 1 Code" then begin
                    if UserSetupT.Get(UserId)then begin
                        if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                    end
                    else
                        Error(DEText000);
                end;
                if(xRec."Salesperson 1 Code" <> "Salesperson 1 Code") and ("Salesperson 1 Code" <> '')then begin
                    if Salesperson.Get("Salesperson 1 Code")then "Salesperson 1 Comm.":=Salesperson."Commission %";
                end;
                if "Salesperson 1 Code" = '' then "Salesperson 1 Comm.":=0;
            //DE3 end
            end;
        }
        field(50021; "Salesperson 2 Code"; Code[10])
        {
            Description = 'DE3';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
                //DE3 begin
                if "Salesperson 2 Code" <> xRec."Salesperson 2 Code" then begin
                    if UserSetupT.Get(UserId)then begin
                        if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                    end
                    else
                        Error(DEText000);
                end;
                if(xRec."Salesperson 2 Code" <> "Salesperson 2 Code") and ("Salesperson 2 Code" <> '')then begin
                    if Salesperson.Get("Salesperson 2 Code")then "Salesperson 2 Comm.":=Salesperson."Commission %";
                end;
                if "Salesperson 2 Code" = '' then "Salesperson 2 Comm.":=0;
            //DE3 end
            end;
        }
        field(50022; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE3';

            trigger OnValidate()
            begin
                //DE3 begin
                if "Salesperson 1 Comm." <> xRec."Salesperson 1 Comm." then begin
                    if UserSetupT.Get(UserId)then begin
                        if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                    end
                    else
                        Error(DEText000);
                end;
            //DE3 end
            end;
        }
        field(50023; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE3';

            trigger OnValidate()
            begin
                //DE3 begin
                if "Salesperson 2 Comm." <> xRec."Salesperson 2 Comm." then begin
                    if UserSetupT.Get(UserId)then begin
                        if UserSetupT."Edit Posted Salesperson(s)" = false then Error(DEText000);
                    end
                    else
                        Error(DEText000);
                end;
            //DE3 end
            end;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;Type,"No.")
    // {
    // SumIndexFields = Quantity,Amount;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Sell-to Customer No.",Type,"No.","Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Posting Date","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code")
    // {
    // SumIndexFields = Amount;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Posting Date","Salesperson 1 Code","Salesperson 2 Code")
    // {
    // SumIndexFields = "Line Amount";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key6;"Document No.","Gen. Prod. Posting Group","Posting Group")
    // {
    // SumIndexFields = Amount,"Inv. Discount Amount","Line Discount Amount";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Posting Group","Gen. Prod. Posting Group","Posting Date")
    // {
    // SumIndexFields = Amount,"Inv. Discount Amount","Line Discount Amount";
    // }
    }
    var UserSetupT: Record "User Setup";
    DEText000: label 'You do not have permission to change this field.';
}
