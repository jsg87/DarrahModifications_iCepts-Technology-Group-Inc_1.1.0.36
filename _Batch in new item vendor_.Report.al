Report 50055 "Batch in new item vendor"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            column(ReportForNavId_1;1)
            {
            }
            trigger OnAfterGetRecord()
            begin
                if "Vendor No." <> '13065-1' then CurrReport.Skip;
                "Vendor No.":='20016-1';
                Modify;
                PurchasePriceT.SetRange("Item No.", "No.");
                PurchasePriceT.SetRange("Vendor No.", '13065-1');
                if PurchasePriceT.FindFirst then begin
                    PurchasePriceT2.SetRange("Item No.", "No.");
                    PurchasePriceT2.SetRange("Vendor No.", '20016-1');
                    if not PurchasePriceT2.FindFirst then begin
                        PurchasePriceT2.Init;
                        PurchasePriceT2."Item No.":="No.";
                        PurchasePriceT2."Vendor No.":='20016-1';
                        PurchasePriceT2."Unit of Measure Code":=Item."Purch. Unit of Measure";
                        if Item."Last Direct Cost" <> 0 then PurchasePriceT2."Direct Unit Cost":=Item."Last Direct Cost"
                        else if PurchasePriceT."Direct Unit Cost" <> 0 then PurchasePriceT2."Direct Unit Cost":=PurchasePriceT."Direct Unit Cost";
                        if PurchasePriceT2."Direct Unit Cost" <> 0 then PurchasePriceT2.Insert;
                    end;
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
    var PurchasePriceT: Record "Purchase Price";
    PurchasePriceT2: Record "Purchase Price";
}
