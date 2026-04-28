Page 50015 "Salesperson Bookings"
{
    Editable = false;
    PageType = List;
    SourceTable = "Salesperson/Purchaser";
    SourceTableView = where("On Snapshot"=const(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(BookedToday; BookedToday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Booked Today';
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
    }
    trigger OnAfterGetRecord()
    begin
        BookedToday:=0;
        MTDBookings:=0;
        //Todays Bookings
        Rec.SetFilter("Date Filter", '%1', WorkDate);
        Rec.CalcFields("Shipped Not Invoiced 1", "Outstanding Amount 1", "Sales Invoice Line Amount 1", "Sales Cr.Memo Line Amt. 1", "Shipped Not Invoiced 2", "Outstanding Amount 2", "Sales Invoice Line Amount 2", "Sales Cr.Memo Line Amt. 2");
        BookedToday:=Rec."Shipped Not Invoiced 1" + Rec."Shipped Not Invoiced 2" + Rec."Outstanding Amount 1" + Rec."Outstanding Amount 2" + Rec."Sales Invoice Line Amount 1" + Rec."Sales Invoice Line Amount 2"; // - "Sales Cr.Memo Line Amt. 1" - "Sales Cr.Memo Line Amt. 1";
        //MTD Bookings
        DateT.SetRange("Period Type", DateT."period type"::Month);
        DateT.SetFilter("Period Start", '<=%1', WorkDate);
        DateT.SetFilter("Period End", '>=%1', WorkDate);
        DateT.FindFirst;
        Rec.SetFilter("Date Filter", '%1..%2', DateT."Period Start", WorkDate);
        Rec.CalcFields("Shipped Not Invoiced 1", "Outstanding Amount 1", "Sales Invoice Line Amount 1", "Sales Cr.Memo Line Amt. 1", "Shipped Not Invoiced 2", "Outstanding Amount 2", "Sales Invoice Line Amount 2", "Sales Cr.Memo Line Amt. 2");
        MTDBookings:=Rec."Shipped Not Invoiced 1" + Rec."Shipped Not Invoiced 2" + Rec."Outstanding Amount 1" + Rec."Outstanding Amount 2" + Rec."Sales Invoice Line Amount 1" + Rec."Sales Invoice Line Amount 2"; // - "Sales Cr.Memo Line Amt. 1" - "Sales Cr.Memo Line Amt. 1";
    end;
    var BookedToday: Decimal;
    MTDBookings: Decimal;
    DateT: Record Date;
}
