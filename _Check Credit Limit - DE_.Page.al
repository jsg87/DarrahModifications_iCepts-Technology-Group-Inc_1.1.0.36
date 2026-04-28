Page 50000 "Check Credit Limit - DE"
{
    // //FP  Credit Check function for Copy Archive documents
    // 
    // //DE2  Added Reason to parameters of several functions
    //        Added code on ShowWarning function to populate the new parameter
    Caption = 'Check Credit Limit';
    DataCaptionExpression = '';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ConfirmationDialog;
    SourceTable = Customer;

    layout
    {
        area(content)
        {
            label(Control2)
            {
                ApplicationArea = Basic, Suite;
                CaptionClass = FORMAT(STRSUBSTNO(Text000, Heading));
                MultiLine = true;
            }
            group(Details)
            {
                Caption = 'Details';

                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(OrderAmountTotalLCY; OrderAmountTotalLCY)
                {
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                    Caption = 'Outstanding Amt. ($)';
                }
                field(ShippedRetRcdNotIndLCY; ShippedRetRcdNotIndLCY)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Shipped/Ret. Rcd. Not Invd. ($)';
                }
                field(OrderAmountThisOrderLCY; OrderAmountThisOrderLCY)
                {
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                    Caption = 'Current Amount ($)';
                }
                field(CustCreditAmountLCY; CustCreditAmountLCY)
                {
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                    Caption = 'Total Amount ($)';
                }
                field("Credit Limit (LCY)"; Rec."Credit Limit (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Balance Due (LCY)"; Rec."Balance Due (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                    CaptionClass = FORMAT(STRSUBSTNO(Text001, FORMAT(Rec.GETRANGEMAX("Date Filter"))));
                }
            }
        }
    }
    actions
    {
        area(navigation)
        {
            group("&Customer")
            {
                Caption = '&Customer';

                action(Card)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Card';
                    Image = EditLines;
                    RunObject = Page "Customer Card";
                    RunPageLink = "No."=field("No."), "Date Filter"=field("Date Filter"), "Global Dimension 1 Filter"=field("Global Dimension 1 Filter"), "Global Dimension 2 Filter"=field("Global Dimension 2 Filter");
                    ShortCutKey = 'Shift+F7';
                }
                action(Statistics)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Customer Statistics";
                    RunPageLink = "No."=field("No."), "Date Filter"=field("Date Filter"), "Global Dimension 1 Filter"=field("Global Dimension 1 Filter"), "Global Dimension 2 Filter"=field("Global Dimension 2 Filter");
                    ShortCutKey = 'F7';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        CalcCreditLimitLCY;
        CalcOverdueBalanceLCY;
    end;
    trigger OnOpenPage()
    begin
        Rec.Copy(Cust2);
    end;
    var Text000: label '%1 Do you still want to record the amount?';
    Text001: label 'Overdue Amounts ($) as of %1';
    Text002: label 'The customer''s credit limit has been exceeded.';
    Text003: label 'This customer has an overdue balance.';
    CurrExchRate: Record "Currency Exchange Rate";
    SalesHeader: Record "Sales Header";
    SalesLine: Record "Sales Line";
    ServHeader: Record "Service Header";
    ServLine: Record "Service Line";
    Cust2: Record Customer;
    SalesSetup: Record "Sales & Receivables Setup";
    CustNo: Code[20];
    Heading: Text[250];
    NewOrderAmountLCY: Decimal;
    OldOrderAmountLCY: Decimal;
    OrderAmountThisOrderLCY: Decimal;
    OrderAmountTotalLCY: Decimal;
    CustCreditAmountLCY: Decimal;
    ShippedRetRcdNotIndLCY: Decimal;
    OutstandingRetOrdersLCY: Decimal;
    RcdNotInvdRetOrdersLCY: Decimal;
    Text004: label 'This customer has an overdue balance and the customer''s credit limit has been exceeded.';
    DEText001: label 'Blocked due to exceeding Credit Limit.';
    DEText002: label 'Blocked due to overdue balance.';
    DEText003: label 'Blocked due to both overdue balance and exeeding Credit limit.';
    procedure GenJnlLineShowWarning(GenJnlLine: Record "Gen. Journal Line"; Reason: Text[80]): Boolean begin
        SalesSetup.Get;
        if SalesSetup."Credit Warnings" = SalesSetup."credit warnings"::"No Warning" then exit(false);
        if GenJnlLine."Account Type" = GenJnlLine."account type"::Customer then exit(ShowWarning(GenJnlLine."Account No.", GenJnlLine."Amount (LCY)", 0, true, Reason));
        exit(ShowWarning(GenJnlLine."Bal. Account No.", -GenJnlLine.Amount, 0, true, Reason));
    end;
    procedure SalesHeaderShowWarning(SalesHeader: Record "Sales Header"; var Reason: Text[80]): Boolean begin
        // Used when additional lines are inserted
        SalesSetup.Get;
        if SalesSetup."Credit Warnings" = SalesSetup."credit warnings"::"No Warning" then exit(false);
        if SalesHeader."Currency Code" = '' then NewOrderAmountLCY:=SalesHeader."Amount Including VAT"
        else
            NewOrderAmountLCY:=ROUND(CurrExchRate.ExchangeAmtFCYToLCY(WorkDate, SalesHeader."Currency Code", SalesHeader."Amount Including VAT", SalesHeader."Currency Factor"));
        if not(SalesHeader."Document Type" in[SalesHeader."document type"::Quote, SalesHeader."document type"::Order, SalesHeader."document type"::"Return Order"])then NewOrderAmountLCY:=NewOrderAmountLCY + SalesLineAmount(SalesHeader."Document Type", SalesHeader."No.");
        exit(ShowWarning(SalesHeader."Bill-to Customer No.", NewOrderAmountLCY, 0, true, Reason));
    end;
    procedure SalesLineShowWarning(SalesLine: Record "Sales Line"; Reason: Text[80]): Boolean begin
        SalesSetup.Get;
        if SalesSetup."Credit Warnings" = SalesSetup."credit warnings"::"No Warning" then exit(false);
        if(SalesHeader."Document Type" <> SalesLine."Document Type") or (SalesHeader."No." <> SalesLine."Document No.")then SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        NewOrderAmountLCY:=SalesLine."Outstanding Amount (LCY)" + SalesLine."Shipped Not Invoiced (LCY)";
        if SalesLine.Find then OldOrderAmountLCY:=SalesLine."Outstanding Amount (LCY)" + SalesLine."Shipped Not Invoiced (LCY)"
        else
            OldOrderAmountLCY:=0;
        if SalesLine."Document Type" <> SalesLine."document type"::Order then begin
            NewOrderAmountLCY:=NewOrderAmountLCY - OldOrderAmountLCY + SalesLineAmount(SalesLine."Document Type", SalesLine."Document No.");
            OldOrderAmountLCY:=0;
        end;
        exit(ShowWarning(SalesHeader."Bill-to Customer No.", NewOrderAmountLCY, OldOrderAmountLCY, false, Reason))end;
    procedure ServiceHeaderShowWarning(ServHeader: Record "Service Header"; Reason: Text[80]): Boolean var
        ServSetup: Record "Service Mgt. Setup";
    begin
        ServSetup.Get;
        SalesSetup.Get;
        if SalesSetup."Credit Warnings" = SalesSetup."credit warnings"::"No Warning" then exit(false);
        NewOrderAmountLCY:=0;
        ServLine.Reset;
        ServLine.SetRange("Document Type", ServHeader."Document Type");
        ServLine.SetRange("Document No.", ServHeader."No.");
        if ServLine.FindSet then repeat if ServHeader."Currency Code" = '' then NewOrderAmountLCY:=NewOrderAmountLCY + ServLine."Amount Including VAT"
                else
                    NewOrderAmountLCY:=NewOrderAmountLCY + ROUND(CurrExchRate.ExchangeAmtFCYToLCY(WorkDate, ServHeader."Currency Code", ServLine."Amount Including VAT", ServHeader."Currency Factor"));
            until ServLine.Next = 0;
        if ServHeader."Document Type" <> ServHeader."document type"::Order then NewOrderAmountLCY:=NewOrderAmountLCY + ServLineAmount(ServHeader."Document Type", ServHeader."No.", ServLine);
        exit(ShowWarning(ServHeader."Bill-to Customer No.", NewOrderAmountLCY, 0, true, Reason));
    end;
    procedure ServiceLineShowWarning(ServLine: Record "Service Line"; Reason: Text[80]): Boolean begin
        SalesSetup.Get;
        if SalesSetup."Credit Warnings" = SalesSetup."credit warnings"::"No Warning" then exit(false);
        if(ServHeader."Document Type" <> ServLine."Document Type") or (ServHeader."No." <> ServLine."Document No.")then ServHeader.Get(ServLine."Document Type", ServLine."Document No.");
        NewOrderAmountLCY:=ServLine."Outstanding Amount (LCY)" + ServLine."Shipped Not Invoiced (LCY)";
        if ServLine.Find then OldOrderAmountLCY:=ServLine."Outstanding Amount (LCY)" + ServLine."Shipped Not Invoiced (LCY)"
        else
            OldOrderAmountLCY:=0;
        if ServLine."Document Type" <> ServLine."document type"::Order then begin
            NewOrderAmountLCY:=NewOrderAmountLCY - OldOrderAmountLCY + ServLineAmount(ServLine."Document Type", ServLine."Document No.", ServLine);
            OldOrderAmountLCY:=0;
        end;
        exit(ShowWarning(ServHeader."Bill-to Customer No.", NewOrderAmountLCY, OldOrderAmountLCY, false, Reason))end;
    local procedure SalesLineAmount(DocType: Integer; DocNo: Code[20]): Decimal begin
        SalesLine.Reset;
        SalesLine.SetRange("Document Type", DocType);
        SalesLine.SetRange("Document No.", DocNo);
        SalesLine.CalcSums("Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)");
        exit(SalesLine."Outstanding Amount (LCY)" + SalesLine."Shipped Not Invoiced (LCY)");
    end;
    local procedure ServLineAmount(DocType: Integer; DocNo: Code[20]; var ServLine2: Record "Service Line"): Decimal begin
        ServLine2.Reset;
        ServLine2.SetRange("Document Type", DocType);
        ServLine2.SetRange("Document No.", DocNo);
        ServLine2.CalcSums("Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)");
        exit(ServLine2."Outstanding Amount (LCY)" + ServLine2."Shipped Not Invoiced (LCY)");
    end;
    local procedure ShowWarning(NewCustNo: Code[20]; NewOrderAmountLCY2: Decimal; OldOrderAmountLCY2: Decimal; CheckOverDueBalance: Boolean; var Reason: Text[80]): Boolean var
        ExitValue: Integer;
    begin
        if NewCustNo = '' then exit;
        CustNo:=NewCustNo;
        NewOrderAmountLCY:=NewOrderAmountLCY2;
        OldOrderAmountLCY:=OldOrderAmountLCY2;
        Rec.Get(CustNo);
        Rec.SetRange("No.", Rec."No.");
        Cust2.Copy(Rec);
        if SalesSetup."Credit Warnings" in[SalesSetup."credit warnings"::"Both Warnings", SalesSetup."credit warnings"::"Credit Limit"]then begin
            CalcCreditLimitLCY;
            if(CustCreditAmountLCY > Rec."Credit Limit (LCY)") and (Rec."Credit Limit (LCY)" <> 0)then begin
                ExitValue:=1;
            end;
        end;
        if CheckOverDueBalance and (SalesSetup."Credit Warnings" in[SalesSetup."credit warnings"::"Both Warnings", SalesSetup."credit warnings"::"Overdue Balance"])then begin
            CalcOverdueBalanceLCY;
            if Rec."Balance Due (LCY)" > 0 then begin
                ExitValue:=ExitValue + 2;
            end;
        end;
        if ExitValue > 0 then begin
            //DE  Defined Reason per Value
            case ExitValue of 1: begin
                Heading:=Text002;
                Reason:=DEText001;
            end;
            2: begin
                Heading:=Text003;
                Reason:=DEText002;
            end;
            3: begin
                Heading:=Text004;
                Reason:=DEText003;
            end;
            end;
            exit(true);
        end;
    end;
    local procedure CalcCreditLimitLCY()
    begin
        if Rec.GetFilter("Date Filter") = '' then Rec.SetFilter("Date Filter", '..%1', WorkDate);
        Rec.CalcFields("Balance (LCY)", "Outstanding Orders (LCY)", "Shipped Not Invoiced (LCY)");
        CalcReturnAmounts(OutstandingRetOrdersLCY, RcdNotInvdRetOrdersLCY);
        OrderAmountTotalLCY:=Rec."Outstanding Orders (LCY)" - OutstandingRetOrdersLCY;
        ShippedRetRcdNotIndLCY:=Rec."Shipped Not Invoiced (LCY)" - RcdNotInvdRetOrdersLCY;
        if Rec."No." = CustNo then begin
            OrderAmountThisOrderLCY:=NewOrderAmountLCY;
            OrderAmountTotalLCY:=OrderAmountTotalLCY - OldOrderAmountLCY;
        end
        else
            OrderAmountThisOrderLCY:=0;
        CustCreditAmountLCY:=Rec."Balance (LCY)" + (Rec."Shipped Not Invoiced (LCY)" - RcdNotInvdRetOrdersLCY) + OrderAmountTotalLCY + OrderAmountThisOrderLCY;
    end;
    local procedure CalcOverdueBalanceLCY()
    begin
        if Rec.GetFilter("Date Filter") = '' then Rec.SetFilter("Date Filter", '..%1', WorkDate);
        Rec.CalcFields("Balance Due (LCY)");
    end;
    procedure CalcReturnAmounts(var OutstandingRetOrdersLCY2: Decimal; var RcdNotInvdRetOrdersLCY2: Decimal): Decimal begin
        SalesLine.Reset;
        SalesLine.SetCurrentkey("Document Type", "Bill-to Customer No.", "Currency Code");
        SalesLine.SetRange("Document Type", SalesLine."document type"::"Return Order");
        SalesLine.SetRange("Bill-to Customer No.", Rec."No.");
        SalesLine.CalcSums("Outstanding Amount (LCY)", "Return Rcd. Not Invd. (LCY)");
        OutstandingRetOrdersLCY2:=SalesLine."Outstanding Amount (LCY)";
        RcdNotInvdRetOrdersLCY2:=SalesLine."Return Rcd. Not Invd. (LCY)";
    end;
    procedure SalesHeaderArcShowWarning(SalesHeader: Record "Sales Header Archive"; Reason: Text[80]): Boolean begin
        // Used when additional lines are inserted
        SalesSetup.Get;
        if SalesSetup."Credit Warnings" = SalesSetup."credit warnings"::"No Warning" then exit(false);
        if SalesHeader."Currency Code" = '' then NewOrderAmountLCY:=SalesHeader."Amount Including VAT"
        else
            NewOrderAmountLCY:=ROUND(CurrExchRate.ExchangeAmtFCYToLCY(WorkDate, SalesHeader."Currency Code", SalesHeader."Amount Including VAT", SalesHeader."Currency Factor"));
        if not(SalesHeader."Document Type" in[SalesHeader."document type"::Order, SalesHeader."document type"::"Return Order"])then NewOrderAmountLCY:=NewOrderAmountLCY + SalesLineAmount(SalesHeader."Document Type", SalesHeader."No.");
        exit(ShowWarning(SalesHeader."Bill-to Customer No.", NewOrderAmountLCY, 0, true, Reason));
    end;
}
