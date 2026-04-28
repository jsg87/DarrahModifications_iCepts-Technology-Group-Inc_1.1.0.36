TableExtension 50107 ICPVendor extends Vendor
{
    fields
    {
        //BCUpgrade DLB Unable to Cancel Procedure in Vendor.dal PostCode.CheckClear
        //Unsupported feature: Code Modification on ""Country/Region Code"(Field 35).OnValidate".
        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code");

        IF "Country/Region Code" <> xRec."Country/Region Code" THEN
          VATRegistrationValidation;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code"); //Curtis per Ben
        #2..4
        */
        //end;
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "Minimum Order Amt."; Decimal)
        {
        }
        field(50002; "Special Vendor"; Boolean)
        {
            Description = 'DE';
        }
        field(50003; "Active Entries"; Boolean)
        {
            CalcFormula = exist("Vendor Ledger Entry" where("Vendor No."=field("No."), "Posting Date"=field("Date Filter")));
            Description = 'DE';
            FieldClass = FlowField;
        }
        field(50004; "Cert of Insurance on File-COI"; Option)
        {
            Description = 'DE';
            OptionCaption = ' ,Yes,No,Rejected,No Response';
            OptionMembers = " ", Yes, No, Rejected, "No Response";

            trigger OnValidate()
            begin
                //DE 041113
                Vend.Reset;
                if "Pay-to Vendor No." <> '' then begin
                    if Vend.Get("Pay-to Vendor No.")then begin
                        Vend."Cert of Insurance on File-COI":="Cert of Insurance on File-COI";
                        Vend."COI Expiration Date":="COI Expiration Date";
                        Vend.Modify;
                    end;
                end
                else
                begin
                    Vend.SetCurrentkey("Pay-to Vendor No.");
                    Vend.SetRange("Pay-to Vendor No.", "No.");
                    if Vend.FindSet then repeat Vend."Cert of Insurance on File-COI":="Cert of Insurance on File-COI";
                            Vend."COI Expiration Date":="COI Expiration Date";
                            Vend.Modify;
                        until Vend.Next = 0;
                end;
            //DE
            end;
        }
        field(50005; "COI Expiration Date"; Date)
        {
            Description = 'DE';

            trigger OnValidate()
            begin
                //DE 041113
                Vend.Reset;
                if "Pay-to Vendor No." <> '' then begin
                    if Vend.Get("Pay-to Vendor No.")then begin
                        Vend."Cert of Insurance on File-COI":="Cert of Insurance on File-COI";
                        Vend."COI Expiration Date":="COI Expiration Date";
                        Vend.Modify;
                    end;
                end
                else
                begin
                    Vend.SetCurrentkey("Pay-to Vendor No.");
                    Vend.SetRange("Pay-to Vendor No.", "No.");
                    if Vend.FindSet then repeat Vend."Cert of Insurance on File-COI":="Cert of Insurance on File-COI";
                            Vend."COI Expiration Date":="COI Expiration Date";
                            Vend.Modify;
                        until Vend.Next = 0;
                end;
            //DE
            end;
        }
        field(50010; "Active Status"; Option)
        {
            DataClassification = ToBeClassified;
            Description = 'DE';
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active, Inactive;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key2;"Pay-to Vendor No.")
    // {
    // }
    }
    var Vend: Record Vendor;
}
