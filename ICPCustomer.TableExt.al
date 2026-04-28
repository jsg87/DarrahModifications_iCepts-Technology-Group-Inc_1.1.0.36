TableExtension 50105 ICPCustomer extends Customer
{
    fields
    {
        //Unsupported feature: Property Modification (Name) on "Contact(Field 8)".
        //Unsupported feature: Property Insertion (Description) on "Contact(Field 8)".
        //Unsupported feature: Property Modification (Name) on ""Phone No."(Field 9)".
        //Unsupported feature: Property Insertion (Description) on ""Phone No."(Field 9)".
        //Unsupported feature: Property Insertion (InitValue) on "Blocked(Field 39)".
        //BCUpgrade DRS --- not sure this can happen. Do they care? Rem'd out PostCode.CheckClearPostCodeCityCounty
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
        field(50000; "Buyer Contact Name"; Text[30])
        {
            Description = 'DE';
        }
        field(50001; "Buyer Email"; Text[50])
        {
            Description = 'DE';
        }
        field(50002; "Buyer Phone No."; Text[30])
        {
            Description = 'DE';
        }
        field(50003; "Buyer Fax No."; Text[30])
        {
            Description = 'DE';
        }
        field(50004; "AP Email"; Text[80])
        {
            Description = 'DE';
        }
        field(50005; "Tax Comment"; Text[30])
        {
            Description = 'DE';
        }
        field(50006; "User Id on Insert"; Code[50])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50007; "Salesperson 2"; Code[20])
        {
            Description = 'DE';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(50008; "Established Date"; Date)
        {
            Description = 'DE';
        }
        field(50009; "XYTD Usual Days to Pay"; Integer)
        {
            Description = 'DE';
        }
        field(50010; "Active Status"; Option)
        {
            Description = 'DE';
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active, Inactive;
        }
        field(50011; "Darrah Account No."; Code[20])
        {
            Description = 'DE14';
        }
        field(50012; "Active Entries"; Boolean)
        {
            CalcFormula = exist("Cust. Ledger Entry" where("Customer No."=field("No."), "Posting Date"=field("Date Filter")));
            Description = 'DE';
            FieldClass = FlowField;
        }
        field(50013; "Main Phone No."; Text[30])
        {
            Description = 'DE';
        }
        field(50014; "Main Contact"; Text[50])
        {
            Description = 'DE';
        }
        field(50015; "Quote Only"; Boolean)
        {
            Description = 'DE49';
        }
        field(50016; "Credit Block"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'ACC';
        }
        field(50017; "Credit Override"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'ACC';
        }
        field(50020; "Skype Address"; Text[80])
        {
        }
        field(50022; Transit; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50023; Locomotive; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50024; "Resistance Welding"; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50025; "Plating Rectifiers"; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50026; "Electro-coating Rectifiers"; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50027; Excitation; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50028; "Rectifier Inverters"; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50029; Mining; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
        field(50030; "DC Drives"; Boolean)
        {
            trigger OnValidate()
            begin
                //DE start
                UpdateContactsIndustry(CurrFieldNo);
            //DE stop
            end;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // 
    // //Unsupported feature: Deletion (KeyCollection) on ""Phone No."(Key)".
    // 
    // 
    // //Unsupported feature: Deletion (KeyCollection) on "Contact(Key)".
    // 
    // key(Key1;"AP Phone No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"AP Contact")
    // {
    // }
    }
    procedure CheckBlockedCustOnDocsDE(Customer: Record Customer; DocType: Enum "Sales Document Type"; Shipment: Boolean; Transaction: Boolean)
    begin
        //DE Begin
        if((Customer.Blocked = "Customer Blocked"::All) and (DocType in[Doctype::Quote, Doctype::Order, Doctype::Invoice, Doctype::"Blanket Order"]))then CustBlockedErrorMessage(Customer, Transaction);
    //DE end
    end;
    procedure UpdateContactsIndustry(pCurrFieldNo: Integer)
    begin
    end;
//BCUpgrade DRS --- could figure out how to do it.
//Unsupported feature: Code Modification on "CheckBlockedCustOnDocs(PROCEDURE 5)".
//procedure CheckBlockedCustOnDocs();
//Parameters and return type have not been exported.
//>>>> ORIGINAL CODE:
//begin
/*
    WITH Cust2 DO BEGIN
      IF "Privacy Blocked" THEN
        CustPrivacyBlockedErrorMessage(Cust2,Transaction);

      IF ((Blocked = Blocked::All) OR
          ((Blocked = Blocked::Invoice) AND
           (DocType IN [DocType::Quote,DocType::Order,DocType::Invoice,DocType::"Blanket Order"])) OR
          ((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::"Blanket Order"]) AND
           (NOT Transaction)) OR
          ((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::Invoice,DocType::"Blanket Order"]) AND
           Shipment AND Transaction))
      THEN
        CustBlockedErrorMessage(Cust2,Transaction);


         if ((Blocked = Blocked::All) or
                ((Blocked = Blocked::Invoice) and
                 (DocType in [DocType::Quote, DocType::Order, DocType::Invoice, DocType::"Blanket Order"])) or
                //((Blocked = Blocked::Ship) and (DocType in [DocType::Quote, DocType::Order, DocType::"Blanket Order"]) and
               //  (not Transaction)) or
                ((Blocked = Blocked::Ship) and (DocType in [DocType::Quote, DocType::Order, DocType::Invoice, DocType::"Blanket Order"]) and
                 Shipment and Transaction))
    END;
    */
//end;
//>>>> MODIFIED CODE:
//begin
/*
    #1..7
          //DE begin
          //((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::"Blanket Order"]) AND
          // (NOT Transaction)) OR
          //DE end
    #10..14
    */
//end;
//Unsupported feature: Property Modification (Fields) on "DropDown(FieldGroup 1)".
//Unsupported feature: Property Modification (Fields) on "Brick(FieldGroup 2)".
}
