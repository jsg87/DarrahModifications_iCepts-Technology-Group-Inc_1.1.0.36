Page 50008 "Sales and Credit Memo Snapshot"
{
    // //DE  Nov. 28, 2011 - Julia Baxter
    // Added Year To Date Sales
    // 
    // //DE18  Added 2 new fields to form dealing with bookings
    //         Added code on OnOpenForm
    //         Made form uneditable
    //         Added new menu button with choice for SalesPerson Bookings
    // 
    // //DE18 09-06-12  Julia Baxter- removed Salesperson 2 from Bookings today and MTD per Diane
    //                                and David Darrah.
    Editable = false;
    SourceTable = "Company Information";
    SourceTableView = sorting("Primary Key");

    layout
    {
        area(content)
        {
            group(Control1240070001)
            {
                field(TodaySales; TodaySales)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Current Day Sales';
                    Editable = false;
                }
                field(TodayCM; TodayCM)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Current Day Credit Memos';
                    Editable = false;
                }
                field(TotalDaySales; TotalDaySales)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Total Current Day';
                    Editable = false;
                }
                field(MonthSales; MonthSales)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Month to Date Sales';
                    Editable = false;
                }
                field(MonthCM; MonthCM)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Month to Date Credit Memos';
                    Editable = false;
                }
                field(TotalMonthSales; TotalMonthSales)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Total Month Sales';
                    Editable = false;
                }
                field(YTDSales; YTDSales)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Year To Date Sales';
                }
                field(BookedToday; BookedToday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Today''s Bookings';
                }
                field(MTDBookings; MTDBookings)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'MTD Bookings';
                }
            }
        }
    }
    actions
    {
        area(navigation)
        {
            group("&Snapshot")
            {
                Caption = '&Snapshot';

                action("Salesperson Bookings")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Salesperson Bookings';
                    Promoted = true;
                    RunObject = Page "Salesperson Bookings";
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        CustLedgEntry.SetCurrentkey("Document Type", "Posting Date");
        CustLedgEntry.SetRange("Posting Date", WorkDate);
        CustLedgEntry.SetRange("Document Type", CustLedgEntry."document type"::Invoice);
        CustLedgEntry.CalcSums("Sales (LCY)");
        TodaySales:=CustLedgEntry."Sales (LCY)";
        CustLedgEntry.SetRange("Document Type", CustLedgEntry."document type"::"Credit Memo");
        CustLedgEntry.CalcSums("Sales (LCY)");
        TodayCM:=-CustLedgEntry."Sales (LCY)";
        MonthNbr:=Date2dmy(WorkDate, 2);
        AccPeriod."Starting Date":=WorkDate;
        AccPeriod.Find('=<');
        FromDate:=AccPeriod."Starting Date"; // first day of accounting period
        AccPeriod.Find('>');
        // for MTD  vs   all of month
        CustLedgEntry.SetRange("Posting Date", FromDate, WorkDate);
        CustLedgEntry.SetRange("Document Type", CustLedgEntry."document type"::Invoice);
        CustLedgEntry.CalcSums("Sales (LCY)");
        MonthSales:=CustLedgEntry."Sales (LCY)";
        CustLedgEntry.SetRange("Document Type", CustLedgEntry."document type"::"Credit Memo");
        CustLedgEntry.CalcSums("Sales (LCY)");
        MonthCM:=-CustLedgEntry."Sales (LCY)";
        TotalDaySales:=TodaySales - TodayCM;
        TotalMonthSales:=MonthSales - MonthCM;
        YearNumber:=Date2dmy(WorkDate, 3);
        FromDateY:=Dmy2date(1, 1, YearNumber);
        ToDateY:=Dmy2date(31, 12, YearNumber);
        //DE
        CustLedgEntry.SetRange("Posting Date", FromDateY, ToDateY);
        CustLedgEntry.SetRange("Document Type", CustLedgEntry."document type"::Invoice);
        CustLedgEntry.CalcSums("Sales (LCY)");
        YearInvoices:=CustLedgEntry."Sales (LCY)";
        CustLedgEntry.SetRange("Document Type", CustLedgEntry."document type"::"Credit Memo");
        CustLedgEntry.CalcSums("Sales (LCY)");
        YearCredits:=-CustLedgEntry."Sales (LCY)";
        YTDSales:=YearInvoices - YearCredits;
        //DE
        //DE18 09-06-12
        //DE18
        //BookedToday := 0;
        //MTDBookings := 0;
        //IF Salesperson.FINDSET THEN BEGIN
        //  REPEAT
        //Todays Bookings
        //    Salesperson.SETFILTER("Date Filter",'%1',WORKDATE);
        //    Salesperson.CALCFIELDS("Shipped Not Invoiced 1","Outstanding Amount 1","Sales Invoice Line Amount 1",
        //      "Sales Cr.Memo Line Amt. 1","Shipped Not Invoiced 2","Outstanding Amount 2","Sales Invoice Line Amount 2",
        //     "Sales Cr.Memo Line Amt. 2");
        //    BookedToday += Salesperson."Shipped Not Invoiced 1" + Salesperson."Shipped Not Invoiced 2" +
        //      Salesperson."Outstanding Amount 1" + Salesperson."Outstanding Amount 2" +
        //      Salesperson."Sales Invoice Line Amount 1" + Salesperson."Sales Invoice Line Amount 2"; //-
        //Salesperson."Sales Cr.Memo Line Amt. 1" - Salesperson."Sales Cr.Memo Line Amt. 1";
        //MTD Bookings
        //    DateT.SETRANGE("Period Type",DateT."Period Type"::Month);
        //    DateT.SETFILTER("Period Start",'<=%1',WORKDATE);
        //    DateT.SETFILTER("Period End",'>=%1',WORKDATE);
        //    DateT.FINDFIRST;
        //    Salesperson.SETFILTER("Date Filter",'%1..%2',DateT."Period Start",WORKDATE);
        //    Salesperson.CALCFIELDS("Shipped Not Invoiced 1","Outstanding Amount 1","Sales Invoice Line Amount 1",
        //      "Sales Cr.Memo Line Amt. 1","Shipped Not Invoiced 2","Outstanding Amount 2","Sales Invoice Line Amount 2",
        //      "Sales Cr.Memo Line Amt. 2");
        //    MTDBookings += Salesperson."Shipped Not Invoiced 1" + Salesperson."Shipped Not Invoiced 2" +
        //      Salesperson."Outstanding Amount 1" + Salesperson."Outstanding Amount 2" +
        //      Salesperson."Sales Invoice Line Amount 1" + Salesperson."Sales Invoice Line Amount 2"; //-
        //Salesperson."Sales Cr.Memo Line Amt. 1" - Salesperson."Sales Cr.Memo Line Amt. 1";
        //  UNTIL Salesperson.NEXT = 0;
        //END;
        //end DE18
        BookedToday:=0;
        MTDBookings:=0;
        if Salesperson.FindSet then begin
            repeat //Todays Bookings
 Salesperson.SetFilter("Date Filter", '%1', WorkDate);
                Salesperson.CalcFields("Shipped Not Invoiced 1", "Outstanding Amount 1", "Sales Invoice Line Amount 1", "Sales Cr.Memo Line Amt. 1");
                BookedToday+=Salesperson."Shipped Not Invoiced 1" + Salesperson."Outstanding Amount 1" + Salesperson."Sales Invoice Line Amount 1";
                //MTD Bookings
                DateT.SetRange("Period Type", DateT."period type"::Month);
                DateT.SetFilter("Period Start", '<=%1', WorkDate);
                DateT.SetFilter("Period End", '>=%1', WorkDate);
                DateT.FindFirst;
                Salesperson.SetFilter("Date Filter", '%1..%2', DateT."Period Start", WorkDate);
                Salesperson.CalcFields("Shipped Not Invoiced 1", "Outstanding Amount 1", "Sales Invoice Line Amount 1", "Sales Cr.Memo Line Amt. 1");
                MTDBookings+=Salesperson."Shipped Not Invoiced 1" + Salesperson."Outstanding Amount 1" + Salesperson."Sales Invoice Line Amount 1";
            until Salesperson.Next = 0;
        end;
    //end DE18
    //DE18 09-06-12 end
    end;
    var CustLedgEntry: Record "Cust. Ledger Entry";
    TodaySales: Decimal;
    TodayCM: Decimal;
    MonthSales: Decimal;
    MonthCM: Decimal;
    MonthNbr: Integer;
    AccPeriod: Record "Accounting Period";
    FromDate: Date;
    TotalMonthSales: Decimal;
    TotalDaySales: Decimal;
    YTDSales: Decimal;
    YearNumber: Integer;
    YearInvoices: Decimal;
    YearCredits: Decimal;
    FromDateY: Date;
    ToDateY: Date;
    "--DE18--": Integer;
    BookedToday: Decimal;
    MTDBookings: Decimal;
    Salesperson: Record "Salesperson/Purchaser";
    DateT: Record Date;
}
