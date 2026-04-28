TableExtension 50167 ICPContact extends Contact
{
    fields
    {
        field(50000; "Buyer Contact Name"; Text[30])
        {
        }
        field(50020; "Skype Address"; Text[80])
        {
        }
        field(50021; "Title Code"; Option)
        {
            Caption = 'Title Code';
            OptionMembers = " ", Buyer, "President/Owner", Marketing, Sales, Engineer;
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
    // key(Key1;"Salesperson Code","Company No.",Type)
    // {
    // }
    }
    procedure FindCustomerForContact(pContactNo: Code[20])pCustomerNo: Code[20]var
        ContactT: Record Contact;
        ContactBusinessRelation: Record "Contact Business Relation";
    begin
        //DE43.2 - New Function
        pCustomerNo:='';
        ContactT.Get(pContactNo);
        if ContactT.Type = ContactT.Type::Person then begin
            ContactT.Get(ContactT."Company No.");
        end;
        ContactBusinessRelation.SetRange("Contact No.", ContactT."No.");
        ContactBusinessRelation.SetRange("Link to Table", ContactBusinessRelation."link to table"::Customer);
        if ContactBusinessRelation.FindFirst then begin
            pCustomerNo:=ContactBusinessRelation."No.";
        end;
    end;
    procedure ViewAllSalesDocsForCustomer(pContactNo: Code[20]; pDocumentType: Integer)
    var
        CustomerNo: Code[20];
        SalesHeader: Record "Sales Header";
        SalesQuotes: Page "Sales Quotes";
        SalesList: Page "Sales List";
        Cust: Record Customer;
    begin
        //DE43.2 - New Function
        CustomerNo:=FindCustomerForContact(pContactNo);
        if CustomerNo <> '' then begin
            Cust.Get(CustomerNo); //DE45 Added
            SalesHeader.Reset;
            //SalesHeader.SETCURRENTKEY("Document Type","Sell-to Customer No.");  DE45 Commented
            //SalesHeader.SETRANGE("Sell-to Customer No.",CustomerNo); DE45 Commented
            SalesHeader.SetRange("Document Type", pDocumentType);
            case pDocumentType of 0: begin
                SalesHeader.SetCurrentkey("Document Type", "Salesperson Code"); //DE45 Added
                SalesHeader.SetRange("Salesperson Code", Cust."Salesperson Code"); //DE45 Added
                SalesQuotes.SetTableview(SalesHeader);
                SalesQuotes.RunModal;
                Clear(SalesQuotes);
            end;
            1: begin
                SalesHeader.SetCurrentkey("Document Type", "Sell-to Customer No."); //DE45 Added
                SalesHeader.SetRange("Sell-to Customer No.", CustomerNo); //DE45 Added
                SalesList.SetTableview(SalesHeader);
                SalesList.RunModal;
                Clear(SalesList);
            end;
            end; // case
        end;
    end;
    procedure ViewAllPostedSalesInvsForCust(pContactNo: Code[20])
    var
        CustomerNo: Code[20];
        SalesInvoiceLine: Record "Sales Invoice Line";
        PostedSalesInvoiceLines: Page "Posted Sales Invoice Lines";
    begin
        //DE43.2 - New Function
        CustomerNo:=FindCustomerForContact(pContactNo);
        if CustomerNo <> '' then begin
            SalesInvoiceLine.Reset;
            SalesInvoiceLine.SetCurrentkey("Sell-to Customer No.");
            SalesInvoiceLine.SetRange("Sell-to Customer No.", CustomerNo);
            PostedSalesInvoiceLines.SetTableview(SalesInvoiceLine);
            PostedSalesInvoiceLines.RunModal;
            Clear(PostedSalesInvoiceLines);
        end;
    end;
    procedure ViewAllPostedSalesInvHdForCust(pContactNo: Code[20])
    var
        CustomerNo: Code[20];
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedSalesInvoices: Page "Posted Sales Invoices";
        Cust: Record Customer;
    begin
        //DE45- New Function
        CustomerNo:=FindCustomerForContact(pContactNo);
        if CustomerNo <> '' then begin
            Cust.Get(CustomerNo);
            SalesInvoiceHeader.Reset;
            SalesInvoiceHeader.SetCurrentkey("Salesperson Code");
            SalesInvoiceHeader.SetRange("Salesperson Code", Cust."Salesperson Code");
            PostedSalesInvoices.SetTableview(SalesInvoiceHeader);
            PostedSalesInvoices.RunModal;
            Clear(PostedSalesInvoices);
        end;
    end;
    procedure ViewAllPostedSalesCMForCust(pContactNo: Code[20])
    var
        CustomerNo: Code[20];
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PostedSalesCrMemo: Page "Posted Sales Credit Memos";
        Cust: Record Customer;
    begin
        //DE45- New Function
        CustomerNo:=FindCustomerForContact(pContactNo);
        if CustomerNo <> '' then begin
            Cust.Get(CustomerNo);
            SalesCrMemoHeader.Reset;
            SalesCrMemoHeader.SetCurrentkey("Salesperson Code");
            SalesCrMemoHeader.SetRange("Salesperson Code", Cust."Salesperson Code");
            PostedSalesCrMemo.SetTableview(SalesCrMemoHeader);
            PostedSalesCrMemo.RunModal;
            Clear(PostedSalesCrMemo);
        end;
    end;
    procedure UpdateContactsIndustry(pCurrFieldNo: Integer)
    begin
        //DE start
        if Type = Type::Company then begin
            repeat if(Cont.Type = Type::Person) and (Cont."Company Name" = "Company Name")then begin
                    case pCurrFieldNo of FieldNo(Transit): Cont.Transit:=Transit;
                    FieldNo(Locomotive): Cont.Locomotive:=Locomotive;
                    FieldNo("Resistance Welding"): Cont."Resistance Welding":="Resistance Welding";
                    FieldNo("Plating Rectifiers"): Cont."Plating Rectifiers":="Plating Rectifiers";
                    FieldNo("Electro-coating Rectifiers"): Cont."Electro-coating Rectifiers":="Electro-coating Rectifiers";
                    FieldNo(Excitation): Cont.Excitation:=Excitation;
                    FieldNo("Rectifier Inverters"): Cont."Rectifier Inverters":="Rectifier Inverters";
                    FieldNo(Mining): Cont.Mining:=Mining;
                    FieldNo("DC Drives"): Cont."DC Drives":="DC Drives";
                    end;
                    Cont.Modify;
                end;
            until Cont.Next = 0;
        end;
    //DE stop
    end;
    var Cont: Record Contact;
    var
}
