pageextension 50239 DEReportMenu extends "Business Manager Role Center"
{
    actions
    {
        addlast(sections)
        {
            group("DE Report Menu")
            {
                action("Inventory Valuation-GenProd")
                {
                    RunObject = report "Inventory Valuation-GenProd";
                    ApplicationArea = All;
                    ToolTip = 'Inventory Valuation - Gen. Prod';
                }
                action("InsideSalesCommission")
                {
                    RunObject = report "Inside Sales Commission";
                    ApplicationArea = All;
                    ToolTip = 'Inside Sales Commission';
                }
                action("ProfitMargin")
                {
                    RunObject = report "Profit Margin";
                    ApplicationArea = All;
                    ToolTip = 'Profit Margin';
                }
                action("SalesTaxDetail")
                {
                    RunObject = report "Tax Detail";
                    ApplicationArea = All;
                    ToolTip = 'Sales Tax Detail';
                }
                action("VendorDeliveryPerformance")
                {
                    RunObject = Report "Vendor Delivery Performance";
                    ApplicationArea = All;
                    ToolTip = 'Vendor Delivery Performance';
                }
                action(PromisedDatePerformance)
                {
                    RunObject = report "Promised Date Performance";
                    ApplicationArea = all;
                    ToolTip = 'Promised Date Performance';
                }
                action(CheckforActiveCV)
                {
                    RunObject = report "Check for Active C/V";
                    ApplicationArea = all;
                    ToolTip = 'Check for Active C/V';
                }
                action(AssemblyOrderAnalysis)
                {
                    RunObject = report "ICPAssemblyOrderAnalysis";
                    ApplicationArea = all;
                    ToolTip = 'Assembly Order Analysis Report';
                }
                action(UploadRecordLinks)
                {
                    RunObject = codeunit "ICPUploadRecordLinks";
                    Caption = 'Upload Record Links';
                    ApplicationArea = all;
                    ToolTip = 'Uploads Record Links from CSV file.';
                }
                action(CorrectBOMComponentRecords)
                {
                    RunObject = xmlport ITGFixBOMComponentsOverwritten;
                    Caption = 'Correct BOM Component Records';
                    ApplicationArea = all;
                    ToolTip = 'Adds Component Records that were overwritten during Conversion.';
                }
            }
        }
    }
}
