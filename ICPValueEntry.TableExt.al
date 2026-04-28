TableExtension 50187 ICPValueEntry extends "Value Entry"
{
    fields
    {
        field(50000; "Source Name"; Text[50])
        {
            Description = 'CCSI - JF Added 060811 - Used in Temp Table in Salesperson Commission reports';
        }
        field(50001; "Slsperson Comm %"; Decimal)
        {
            Description = 'CCSI - JF Added 060811 - Used in Temp Table in Salesperson Commission reports';
        }
        field(50002; "Salesperson 2 Code"; Code[10])
        {
            Description = 'DE12.1';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50003; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE12.1';
        }
        field(50004; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE12.1';
        }
        field(50005; "Salesperson 1 Code"; Code[10])
        {
            Description = 'DE12.1';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50006; "Order Date"; Date)
        {
            Description = 'DE37';
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Item Ledger Entry No.","Capacity Ledger Entry No.")
    // {
    // SumIndexFields = "Cost Amount (Actual)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key2;"Job No.","Job Task No.","Document No.","Item Ledger Entry Type","Job Ledger Entry No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Job Ledger Entry No.")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key4;"Posting Date","Entry Type")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key5;"Item Ledger Entry Type","Item Ledger Entry No.","Posting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key6;"Salespers./Purch. Code","Source Name")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Posting Date","Salesperson 1 Code","Salesperson 2 Code","Document Type","Document No.","Document Line No.")
    // {
    // SumIndexFields = "Sales Amount (Actual)","Cost Amount (Actual)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key8;"Item No.","Posting Date","Item Ledger Entry Type","Job No.","Invoiced Quantity","Document Type")
    // {
    // SumIndexFields = "Invoiced Quantity";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key9;"Order Date","Salesperson 1 Code","Salesperson 2 Code","Document Type","Document No.","Document Line No.")
    // {
    // SumIndexFields = "Sales Amount (Actual)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key10;"Inventory Posting Group","Gen. Prod. Posting Group","Item Ledger Entry Type","Posting Date")
    // {
    // SumIndexFields = "Cost Amount (Actual)","Sales Amount (Actual)","Cost Amount (Expected)";
    // }
    }
    procedure GetCorrectedCostAmountActual(var pCorrectedCostAmountActual: Decimal; var pCostAmountExpected: Decimal; var pSalesAmountActual: Decimal; var pProfitAmount: Decimal; var pProfitPercent: Decimal; var pAsterisk: Text[1])
    var
        ItemT: Record Item;
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        //De38 - New Function
        // This function calculates four values: pSalesAmountActual, pCostAmountExpected, pCorrectedCostAmountActual, pProfitAmount,
        // pProfitPercent and pAsterisk
        pCorrectedCostAmountActual:="Cost Amount (Actual)";
        pSalesAmountActual:="Sales Amount (Actual)";
        pCostAmountExpected:="Cost Amount (Expected)";
        pAsterisk:='';
        pProfitAmount:="Sales Amount (Actual)" - "Cost Amount (Actual)";
        if "Sales Amount (Actual)" <> 0 then pProfitPercent:=ROUND(pProfitAmount / "Sales Amount (Actual)" * 100)
        else
            pProfitPercent:=0;
        if not ItemT.Get("Item No.")then exit;
        if "Document Type" = "document type"::"Sales Credit Memo" then begin
            SalesCrMemoLine.SetRange("Document No.", "Document No.");
            SalesCrMemoLine.SetRange("Line No.", "Document Line No.");
            if not SalesCrMemoLine.FindFirst then exit;
        end;
        if ItemT."Inventory Value Zero" then begin
            pCorrectedCostAmountActual:=ROUND(ItemT."Last Direct Cost" * "Invoiced Quantity");
            pAsterisk:='*';
        end
        else
        begin
            if "Document Type" = "document type"::"Sales Credit Memo" then if SalesCrMemoLine."Unit Cost (LCY)" = 0 then begin
                    pCorrectedCostAmountActual:=ROUND(ItemT."Last Direct Cost" * "Invoiced Quantity");
                    pAsterisk:='*';
                end
                else
                    pCorrectedCostAmountActual:=ROUND(SalesCrMemoLine."Unit Cost (LCY)" * "Invoiced Quantity");
        end;
        pProfitAmount:="Sales Amount (Actual)" + pCorrectedCostAmountActual;
        pProfitPercent:=0;
        if "Sales Amount (Actual)" <> 0 then pProfitPercent:=ROUND(pProfitAmount / "Sales Amount (Actual)" * 100);
        if pAsterisk <> '*' then begin
            if SalesSetup."Margin % Test" = 0 then begin
                SalesSetup.Get;
                SalesSetup.TestField("Margin % Test");
            end;
            if pProfitPercent > SalesSetup."Margin % Test" then begin
                pAsterisk:='*';
                pCorrectedCostAmountActual:=ROUND(ItemT."Last Direct Cost" * "Invoiced Quantity");
                pProfitAmount:="Sales Amount (Actual)" + pCorrectedCostAmountActual;
                if "Sales Amount (Actual)" <> 0 then pProfitPercent:=ROUND(pProfitAmount / "Sales Amount (Actual)" * 100);
            end;
        end;
    end;
    var SalesSetup: Record "Sales & Receivables Setup";
}
