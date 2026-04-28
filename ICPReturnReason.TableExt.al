TableExtension 50195 ICPReturnReason extends "Return Reason"
{
    fields
    {
        field(50000; "Return ($)"; Decimal)
        {
            CalcFormula = sum("Purchase Return Buffer"."Amt. Credited" where("Return Code"=field(Code), "Transaction Type"=field("Transaction Type Filter"), "Document Date"=field("Date Filter")));
            Description = 'DE flow field';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "Return Qty"; Decimal)
        {
            CalcFormula = sum("Purchase Return Buffer"."Qty. Credited" where("Return Code"=field(Code), "Transaction Type"=field("Transaction Type Filter"), "Document Date"=field("Date Filter")));
            Description = 'DE flow field';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "Transaction Type Filter"; Option)
        {
            Description = 'DE Flow filter';
            FieldClass = FlowFilter;
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase, Sale;
        }
        field(50020; "Date Filter"; Date)
        {
            Description = 'DE Flow filter';
            FieldClass = FlowFilter;
        }
    }
}
