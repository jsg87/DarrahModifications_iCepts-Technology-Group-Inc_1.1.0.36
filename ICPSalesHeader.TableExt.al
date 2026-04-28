TableExtension 50111 ICPSalesHeader extends "Sales Header"
{
    fields
    {
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "User Id on Make Order"; Code[50])
        {
            Editable = false;
        }
        field(50002; "Salesperson 2"; Code[20])
        {
            Description = 'DE';
            TableRelation = "Salesperson/Purchaser".Code;

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
                SPCode2: Code[20];
            begin
                //DE3
                SPCode2:='';
                if "Ship-to Code" <> '' then begin
                    if ShipToAddr.Get("Sell-to Customer No.", "Ship-to Code")then begin
                        SPCode2:=ShipToAddr."Salesperson 2";
                    end
                    else
                    begin
                        if Cust.Get(Rec."Bill-to Customer No.")then begin
                            SPCode2:=Cust."Salesperson 2";
                        end;
                    end;
                end
                else
                begin
                    if Cust.Get("Bill-to Customer No.")then begin
                        SPCode2:=Cust."Salesperson 2";
                    end;
                end;
                if "Salesperson 2" <> SPCode2 then begin
                    if UserSetup.Get(UserId)then begin
                        if not UserSetup."Edit Posted Salesperson(s)" then Error(DEText000);
                    end
                    else
                        Error(DEText000);
                end;
                if(xRec."Salesperson 2" <> "Salesperson 2") and ("Salesperson 2" <> '')then begin
                    if Salesperson.Get("Salesperson 2")then "Salesperson 2 Comm.":=Salesperson."Commission %";
                end;
                if "Salesperson 2" = '' then "Salesperson 2 Comm.":=0;
                if SalesLinesExist then Message(DEText002, '2');
            //end DE3
            end;
        }
        field(50003; "Cust. Shipping Acct. No."; Code[30])
        {
            Description = 'DE4';
        }
        field(50004; "Exception Ship Method Code"; Code[10])
        {
            Description = 'DE40';
            TableRelation = "Shipment Method";
        }
        field(50005; "Exception Ship Agent Code"; Code[10])
        {
            Description = 'DE40';
            TableRelation = "Shipping Agent";
        }
        field(50006; "Exception Cust .Ship Acct No."; Code[30])
        {
            Description = 'DE40';
        }
        field(50007; "Exception Ship Agent Serv Code"; Code[10])
        {
            Description = 'DE40';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code"=field("Shipping Agent Code"));
        }
        field(50008; "Exception Shipping Time"; DateFormula)
        {
            Description = 'DE40';
        }
        field(50009; "Reason Late"; Option)
        {
            Description = 'DE40';
            OptionMembers = " ", A, B, C;
        }
        field(50010; "Web Site Order"; Boolean)
        {
        }
        field(50011; ITAR; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'DE79';
        }
        field(50012; Overridden; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE3';
        }
        field(50021; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE3';
        }
        field(50030; "Ready for Picking"; Boolean)
        {
            Description = 'DE5';
            Editable = false;
        }
        field(50031; "Ready for Picking (Flowfield)"; Boolean)
        {
        /* BCUpdate DRS  
             CalcFormula = exist("Sales Line" where("Document Type" = field("Document Type"),
                                                      "Document No." = field("No."),
                                                      "Qty. to Pick" = filter(> 0)));
              Description = 'DE5';
              Editable = false;
              FieldClass = FlowField; */
        }
        field(50032; "Allow Post of Blocked Order"; Boolean)
        {
            Description = 'DE6.3';

            trigger OnValidate()
            begin
                //DE6.3 START
                if "Allow Post of Blocked Order" <> xRec."Allow Post of Blocked Order" then begin
                    UserSetup.Get(UserId);
                    if not UserSetup."Bypass Credit Warning" then Error(DEText005, FieldCaption("Allow Post of Blocked Order"));
                end;
            //DE6.3 FINISH
            end;
        }
        field(50033; "No. Pick Printed"; Integer)
        {
            Description = 'DE6.4';
            Editable = false;
        }
        field(50034; "Sales Return Closed"; Boolean)
        {
            Description = 'DE24';
            Editable = false;
        }
        field(50035; "Sales Return Closed-not Posted"; Boolean)
        {
            Description = 'DE24.1';
            Editable = false;
        }
        field(50036; "Orig. Ship-to Code"; Code[10])
        {
            Description = 'DE35';
            TableRelation = "Ship-to Address".Code where("Customer No."=field("Sell-to Customer No."));

            trigger OnValidate()
            begin
                if("Document Type" = "document type"::"Return Order") or ("Document Type" = "document type"::"Credit Memo")then begin
                    if "Orig. Ship-to Code" <> '' then begin
                        ShipToAddr.Get("Sell-to Customer No.", "Orig. Ship-to Code");
                        "Orig. Ship-to Name":=ShipToAddr.Name;
                        "Orig. Ship-to Name 2":=ShipToAddr."Name 2";
                        "Orig. Ship-to Address":=ShipToAddr.Address;
                        "Orig. Ship-to Address 2":=ShipToAddr."Address 2";
                        "Orig. Ship-to City":=ShipToAddr.City;
                        "Orig. Ship-to Post Code":=ShipToAddr."Post Code";
                        "Orig. Ship-to County":=ShipToAddr.County;
                        Validate("Orig. Ship-to Country Code", ShipToAddr."Country/Region Code");
                        "Orig. Ship-to Contact":=ShipToAddr.Contact;
                    end
                    else
                    begin
                        "Orig. Ship-to Name":='';
                        "Orig. Ship-to Name 2":='';
                        "Orig. Ship-to Address":='';
                        "Orig. Ship-to Address 2":='';
                        "Orig. Ship-to City":='';
                        "Orig. Ship-to Post Code":='';
                        "Orig. Ship-to County":='';
                        "Orig. Ship-to Country Code":='';
                        "Orig. Ship-to Contact":='';
                    end;
                end;
            end;
        }
        field(50037; "Orig. Ship-to Name"; Text[50])
        {
            Caption = 'Ship-to Name';
            Description = 'DE35';

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to Name":="Orig. Ship-to Name";
            end;
        }
        field(50038; "Orig. Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
            Description = 'DE35';

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to Name 2":="Orig. Ship-to Name 2";
            end;
        }
        field(50039; "Orig. Ship-to Address"; Text[50])
        {
            Caption = 'Ship-to Address';
            Description = 'DE35';

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to Address":="Orig. Ship-to Address";
            end;
        }
        field(50040; "Orig. Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            Description = 'DE35';

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to Address 2":="Orig. Ship-to Address 2";
            end;
        }
        field(50041; "Orig. Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            Description = 'DE35';

            trigger OnLookup()
            begin
            //99999PostCode.LookUpCity("Orig. Ship-to City","Orig. Ship-to Post Code","Orig. Ship-to County",TRUE);
            end;
            trigger OnValidate()
            begin
                //99999IF "Date Received" = 0D THEN
                //99999  PostCode.ValidateCity("Orig. Ship-to City","Orig. Ship-to Post Code","Orig. Ship-to County");
                if "Orig. Ship-to Code" = '' then Validate("Ship-to City", "Orig. Ship-to City");
            end;
        }
        field(50042; "Orig. Ship-to Contact"; Text[50])
        {
            Caption = 'Ship-to Contact';
            Description = 'DE35';

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to Contact":="Orig. Ship-to Contact";
            end;
        }
        field(50043; "Orig. Ship-to Post Code"; Code[20])
        {
            Caption = 'Ship-to ZIP Code';
            Description = 'DE35';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                BlankCode: Code[20];
            begin
                PostCode.LookupPostCode("Orig. Ship-to City", "Orig. Ship-to Post Code", "Orig. Ship-to County", BlankCode);
            end;
            trigger OnValidate()
            begin
                //99999IF "Date Received" = 0D THEN
                //99999PostCode.ValidatePostCode("Orig. Ship-to City","Orig. Ship-to Post Code","Orig. Ship-to County");
                if "Orig. Ship-to Code" = '' then Validate("Ship-to Post Code", "Orig. Ship-to Post Code");
            end;
        }
        field(50044; "Orig. Ship-to County"; Text[20])
        {
            Caption = 'Ship-to State';
            Description = 'DE35';

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to County":="Orig. Ship-to County";
            end;
        }
        field(50045; "Orig. Ship-to Country Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            Description = 'DE35';
            TableRelation = "Country/Region";

            trigger OnValidate()
            begin
                if "Orig. Ship-to Code" = '' then "Ship-to Country/Region Code":="Orig. Ship-to Country Code";
            end;
        }
        field(50046; "Sales Quote Closed"; Boolean)
        {
            Caption = '"Sales Quote Closed"';
            Description = 'DE64';
        }
        field(50047; "Order Received"; Boolean)
        {
            Caption = '"Order Received"';
            Description = 'DE64';
        }
        modify("External Document No.")
        {
        Caption = 'Customer PO';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Order Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Sell-to Customer Name")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Document Type","Salesperson Code")
    // {
    // }
    }
    procedure CheckPaymentMethod(PayMethCode: Code[10]; BillToCustNo: Code[20])
    var
        DECust: Record Customer;
    begin
        //DE12
        if(PayMethCode = 'WIRE') or (PayMethCode = 'CC') or (PayMethCode = 'CASH')then if DECust.Get(BillToCustNo)then if DECust.Blocked = Cust.Blocked::" " then begin
                    DECust.Blocked:=Cust.Blocked::Ship;
                    DECust.Modify;
                end;
    //DE12
    end;
    procedure UpdateSalesLines2(ChangedFieldName: Text[100]; AskQuestion: Boolean)
    var
        JobTransferLine: Codeunit "Job Transfer Line";
        ChangeLogMgt: Codeunit "Change Log Management";
        RecRef: RecordRef;
        xRecRef: RecordRef;
        Question: Text[250];
    begin
        if not SalesLinesExist then exit;
        //99999DocDim.LOCKTABLE;
        SalesLine.LockTable;
        xRecRef.GetTable(xRec);
        Modify;
        RecRef.GetTable(Rec);
        ChangeLogMgt.LogModification(RecRef);
        SalesLine.Reset;
        SalesLine.SetRange("Document Type", "Document Type");
        SalesLine.SetRange("Document No.", "No.");
        if SalesLine.FindSet then repeat xRecRef.GetTable(SalesLine);
                case ChangedFieldName of //DE6.2 BEGIN
 FieldCaption("Order Date"): if SalesLine."No." <> '' then SalesLine."Order Date":="Order Date";
                //DE6.2 end
                end;
                SalesLine.Modify;
                RecRef.GetTable(SalesLine);
                ChangeLogMgt.LogModification(RecRef);
            until SalesLine.Next = 0;
    end;
    procedure CreateSalesHeaderCommments(var SalesHeader: Record "Sales Header")
    var
        CommentLine: Record "Comment Line";
        SalesCommentLine: record "Sales Comment Line";
    begin
        //RFM10366 DXD 10.4.23
        if SalesHeader."No." <> '' then begin
            CommentLine.RESET;
            CommentLine.SetFilter("Table Name", '%1', "Comment Line Table Name"::Customer);
            CommentLine.SetRange("No.", SalesHeader."Sell-to Customer No.");
            CommentLine.SETRANGE(SalesHeaderComment, TRUE);
            if CommentLine.FindSet()then begin
                repeat SalesCommentLine.Init();
                    SalesCommentLine."Document Type":=SalesHeader."Document Type";
                    SalesCommentLine."No.":=SalesHeader."No.";
                    SalesCommentLine."Line No.":=CommentLine."Line No.";
                    SalesCommentLine.Date:=CommentLine.Date;
                    SalesCommentLine.Comment:=CommentLine.Comment;
                    SalesCommentLine."Print On Credit Memo":=CommentLine."PrintOnCreditMemo"; //RFM10555
                    SalesCommentLine."Print On Invoice":=CommentLine."PrintOnInvoice"; //RFM10555
                    SalesCommentLine."Print On Order Confirmation":=CommentLine."PrintOnOrderConfirmation"; //RFM10555
                    SalesCommentLine."Print On Pick Ticket":=CommentLine."PrintOnPickTicket"; //RFM10555
                    SalesCommentLine."Print On Quote":=CommentLine."PrintOnQuote"; //RFM10555
                    SalesCommentLine."Print On Return Authorization":=CommentLine."PrintOnReturnAuthorization"; //RFM10555
                    SalesCommentLine."Print On Return Receipt":=CommentLine."PrintOnReturnReceipt"; //RFM10555
                    SalesCommentLine."Print On Shipment":=CommentLine."PrintOnShipment"; //RFM10555
                    SalesCommentLine.Insert();
                until CommentLine.next = 0;
            end;
        end;
    //RFM10366 END
    end;
    var Cust: Record Customer;
    PostCode: Record "Post Code";
    SalesLine: Record "Sales Line";
    UserSetup: Record "User Setup";
    DEText002: label 'Salesperson %1 has been changed in the header but not the lines. \You will need to manually change the lines.';
    DEText005: label 'You do not have permission to change the %1 field.';
    DEText000: label 'You do not have permission to edit the Salesperson field.';
    ShipToAddr: Record "Ship-to Address";
}
