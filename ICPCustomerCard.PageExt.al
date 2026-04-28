PageExtension 50201 ICPCustomerCard extends "Customer Card"
{
    layout
    {
        //Unsupported feature: Property Insertion (Visible) on ""CFDI Purpose"(Control 1020001)".
        //Unsupported feature: Property Insertion (Visible) on ""CFDI Relation"(Control 1020003)".
        //Unsupported feature: Property Modification (SourceExpr) on "ContactName(Control 16)".
        //Unsupported feature: Property Modification (SourceExpr) on ""Phone No."(Control 12)".
        //Unsupported feature: Property Modification (Name) on ""Phone No."(Control 12)".
        addafter("Salesperson Code")
        {
            field("Salesperson 2"; Rec."Salesperson 2")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Darrah Account No."; Rec."Darrah Account No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Quote Only"; Rec."Quote Only")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Blocked)
        {
            field("Active Status"; Rec."Active Status")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Active Entries"; Rec."Active Entries")
            {
                ApplicationArea = Basic, Suite;
            }
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Established Date"; Rec."Established Date")
            {
                ApplicationArea = Basic, Suite;
                Editable = false;
            }
        }
        addafter("Disable Search by Name")
        {
            field("Credit Block"; Rec."Credit Block")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Credit Override"; Rec."Credit Override")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addfirst(ContactDetails)
        {
            field("Main Contact"; Rec."Main Contact")
            {
                ApplicationArea = Basic, Suite;
                Editable = ContactEditable;
                Importance = Promoted;

                trigger OnValidate()
                begin
                //DRS BCUpgrade 3/3023  ContactOnAfterValidate;
                end;
            }
            field("Main Phone No."; Rec."Main Phone No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Home Page")
        {
            field("Buyer Contact Name"; Rec."Buyer Contact Name")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Buyer Email"; Rec."Buyer Email")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Buyer Phone No."; Rec."Buyer Phone No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Buyer Fax No."; Rec."Buyer Fax No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Tax Identification Type")
        {
            field("Tax Comment"; Rec."Tax Comment")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Check Date Separator")
        {
            field("AvgDaysToPay[1]"; AvgDaysToPay[1])
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Average Days to Pay This Year';
                Editable = false;
            }
            field("AvgDaysToPay[2]"; AvgDaysToPay[2])
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Average Days to Pay Last Year';
                Editable = false;
            }
        }
        moveafter("Credit Limit (LCY)"; "Privacy Blocked")
    }
    actions
    {
        addafter(Contact)
        {
            action("Shipping Agents")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Shipping Agents';
                RunObject = Page "Customer Shipping Agents";
                RunPageLink = "Customer No."=field("No."), "Ship-to Code"=const('');
            }
        }
        addafter(CustomerReportSelections)
        {
            separator(Action1000000017)
            {
            }
            action(PopUpNoteEntry)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pop-Up Note Entry';
                Image = Note;
            }
        }
        addafter(Action140)
        {
            action("Customer Order Status")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer &Order Status';
                Image = StatisticsDocument;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Customer Order Status";
                RunPageLink = "No."=field("No.");
                ToolTip = 'View the status of open orders for this customer';
            }
        }
        addafter("Recurring Sales Lines")
        {
            action("S&td. Cust. Sales Codes")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'S&td. Cust. Sales Codes';
                RunObject = Page "Standard Customer Sales Codes";
                RunPageLink = "Customer No."=field("No.");
            }
            action("Customer Shipping Label")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Shipping Label';
                RunObject = Page "Customer Shipping Label";
                RunPageLink = "Customer No."=field("No.");
            }
        }
        addafter(Service)
        {
            group(ActionGroup1000000005)
            {
                Caption = '&Jobs';

                action("Customer Job List")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Customer''s Jobs';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("Bill-to Customer Job List")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bill-to''s Jobs';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("Create New Job")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Create &New Job';
                    Image = Insert;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("View Customer Specific Items")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'View Customer Specific &Items';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("View Customer Specific Resources")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'View Customer Specific &Resources';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
            }
        }
        addafter("Report Statement")
        {
            action("<Action1240070004>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Credit Status';
                Image = "Report";
                Promoted = false;
                RunObject = Report "Customer Credit Status";
            }
        }
    }
    var[InDataSet]
    P1Visible: Boolean;
    "--DE--": Integer;
    CustLedgEntry2: Record "Cust. Ledger Entry";
    CustLedgEntry3: Record "Cust. Ledger Entry";
    DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
    DateFilterCalc: Codeunit "DateFilter-Calc";
    CustLedgEntry: array[6]of Record "Cust. Ledger Entry";
    CustDateFilter: array[3]of Text[30];
    CustDateName: array[3]of Text[30];
    TotalRemainAmountLCY: array[6]of Decimal;
    NoOfDoc: array[3, 6]of Integer;
    AvgDaysToPay: array[3]of Decimal;
    DaysToPay: Decimal;
    NoOfInv: Integer;
    HighestBalanceLCY: array[3]of Decimal;
    CustBalanceLCY: Decimal;
    i: Integer;
    j: Integer;
    WeightedDays: array[3]of Decimal;
    ExtAmt: Decimal;
    TotAmt: Decimal;
    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".
    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CreateCustomerFromTemplate;
    ActivateFields;
    StyleTxt := SetStyle;
    #4..31
      IF IsOfficeAddin THEN
        CurrPage.AgedAccReceivableChart2.PAGE.UpdateChartForCustomer("No.");
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..34

    //DE START
    CLEAR(AvgDaysToPay);
    CLEAR(HighestBalanceLCY);
    CLEAR(WeightedDays);
    ExtAmt := 0;
    TotAmt := 0;
    DateFilterCalc.CreateFiscalYearFilter(CustDateFilter[1],CustDateName[1],WORKDATE,0);
    DateFilterCalc.CreateFiscalYearFilter(CustDateFilter[2],CustDateName[2],WORKDATE,-1);

    FOR i := 1 TO 2 DO BEGIN
      CustLedgEntry2.RESET;
      CustLedgEntry2.SETCURRENTKEY("Customer No.","Posting Date");
      CustLedgEntry2.SETRANGE("Customer No.","No.");

      CustLedgEntry2.SETFILTER("Posting Date",CustDateFilter[i]);
      CustLedgEntry2.SETRANGE("Posting Date",0D,CustLedgEntry2.GETRANGEMAX("Posting Date"));
      DtldCustLedgEntry2.SETCURRENTKEY("Customer No.","Posting Date");
      CustLedgEntry2.COPYFILTER("Customer No.",DtldCustLedgEntry2."Customer No.");
      CustLedgEntry2.COPYFILTER("Posting Date",DtldCustLedgEntry2."Posting Date");
    //DtldCustLedgEntry2.CALCSUMS("Amount (LCY)");
    //CustBalanceLCY := DtldCustLedgEntry2."Amount (LCY)";
    //HighestBalanceLCY[i] := CustBalanceLCY;
      DaysToPay := 0;
      NoOfInv := 0;

      CustLedgEntry2.SETFILTER("Posting Date",CustDateFilter[i]);
      IF CustLedgEntry2.FIND('+') THEN
        REPEAT
          j := CustLedgEntry2."Document Type";
          IF j > 0 THEN
            NoOfDoc[i][j] := NoOfDoc[i][j] + 1;

    //    CustLedgEntry2.CALCFIELDS("Amount (LCY)");
    //    CustBalanceLCY := CustBalanceLCY - CustLedgEntry2."Amount (LCY)";
    //    IF CustBalanceLCY > HighestBalanceLCY[i] THEN
    //      HighestBalanceLCY[i] := CustBalanceLCY;

          // Optimized Approximation
          IF (CustLedgEntry2."Document Type" = CustLedgEntry2."Document Type"::Invoice) AND
             NOT CustLedgEntry2.Open
          THEN
            IF CustLedgEntry2."Closed at Date" > CustLedgEntry2."Posting Date" THEN
              UpdateDaysToPay(CustLedgEntry2."Closed at Date" - CustLedgEntry2."Posting Date")
            ELSE
              IF CustLedgEntry2."Closed by Entry No." <> 0 THEN BEGIN
                IF CustLedgEntry3.GET(CustLedgEntry2."Closed by Entry No.") THEN
                  UpdateDaysToPay(CustLedgEntry3."Posting Date" - CustLedgEntry2."Posting Date");
              END ELSE BEGIN
                CustLedgEntry3.SETCURRENTKEY("Closed by Entry No.");
                CustLedgEntry3.SETRANGE("Closed by Entry No.",CustLedgEntry2."Entry No.");
                IF CustLedgEntry3.FIND('+') THEN
                  UpdateDaysToPay(CustLedgEntry3."Posting Date" - CustLedgEntry2."Posting Date");
              END;

        UNTIL CustLedgEntry2.NEXT(-1) = 0;
    IF NoOfInv <> 0 THEN
      AvgDaysToPay[i] := DaysToPay / NoOfInv;
    //IF TotAmt <> 0 THEN
    //  WeightedDays[i] := ExtAmt / TotAmt;
    END;
    //DE FINISH
    */
    //end;
    procedure UpdateDaysToPay(NoOfDays: Integer)
    begin
        DaysToPay:=DaysToPay + NoOfDays;
        ExtAmt:=ExtAmt + (CustLedgEntry2."Amount (LCY)" * NoOfDays);
        TotAmt:=TotAmt + CustLedgEntry2."Amount (LCY)";
        NoOfInv:=NoOfInv + 1;
    end;
}
