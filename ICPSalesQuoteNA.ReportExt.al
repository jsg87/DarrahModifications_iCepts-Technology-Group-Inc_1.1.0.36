reportextension 50003 ICPSalesQuoteNA extends "Sales Quote NA"
{
    dataset
    {
        add("Sales Header")
        {
            column(CustShippingAcctNo; "Cust. Shipping Acct. No.")
            {
            }
            column(OrderDate; "Order Date")
            {
            }
            column(ShipmentMethodCode; "Shipment Method Code")
            {
            }
            column(ShippingAgentCode; "Shipping Agent Code")
            {
            }
            column(ShippingAgentServiceCode; "Shipping Agent Service Code")
            {
            }
            column(ISOTag; CompanyInfoTemp."Footer Picture")
            {
            }
        }
        add("SalesLine")
        {
            column(LeadTime; TempSalesLine2."Lead Time")
            {
            }
        }
        modify("Sales Header")
        {
        trigger OnBeforePreDataItem()
        begin
            CompanyInfoTemp.get;
            CompanyInfoTemp.CalcFields("Footer Picture");
        end;
        }
        modify("Sales Line")
        {
        trigger OnAfterPreDataItem()
        var
            myInt: Integer;
        begin
            TempSalesLine2.reset;
            TempSalesLine2.DeleteAll();
        end;
        trigger OnAfterAfterGetRecord()
        var
            myInt: Integer;
            SalesCommentLine: Record "Sales Comment Line";
            HighestLineNo: Integer;
        begin
            TempSalesLine2:="Sales Line";
            HighestLineNo:="Sales Line"."Line No.";
            TempSalesLine2.insert();
            SalesCommentLine.reset;
            SalesCommentLine.SetCurrentKey("Document Type", "No.", "Document Line No.");
            SalesCommentLine.Setrange("Document Type", SalesCommentLine."Document Type"::Quote);
            SalesCommentLine.SETRANGE("No.", "Sales Line"."Document No.");
            SalesCommentLine.SETRANGE("Document Line No.", "Sales Line"."Line No.");
            SalesCommentLine.SetRange("Print On Quote", TRUE);
            if SalesCommentLine.FindSet()then begin
                repeat TempSalesLine2.init;
                    TempSalesLine2."Document Type":="Sales Line"."Document Type";
                    TempSalesLine2."Document No.":="Sales Line"."Document No.";
                    TempSalesLine2."Line No.":=HighestLineNo + 10;
                    HighestLineNo:=TempSalesLine2."Line No.";
                    if StrLen(SalesCommentLine.Comment) <= MaxStrLen(TempSalesLine2.Description)then TempSalesLine2.Description:=SalesCommentLine.Comment
                    else
                        TempSalesLine2.Description:=CopyStr(SalesCommentLine.Comment, 1, MaxStrLen(TempSalesLine2.Description));
                    TempSalesLine2."Description 2":='';
                    TempSalesLine2."Lead Time":=''; //10.24.23
                    TempSalesLine2.insert();
                until SalesCommentLine.next = 0;
            end;
        end;
        }
        modify(salesline)
        {
        trigger OnAfterPreDataItem()
        var
            myInt: Integer;
        begin
            NumberOfLines2:=TempSalesLine2.count;
            OnLineNumber2:=0;
        end;
        trigger OnAfterAfterGetRecord()
        var
        begin
            if OnLineNumber2 < NumberOfLines2 then begin
                OnLineNumber2:=OnLineNumber2 + 1;
                if OnLineNumber2 = 1 then TempSalesLine2.find('-')
                else
                    TempSalesLine2.next;
                LeadTimeT:=TempSalesLine2."Lead Time";
            end end;
        }
    }
    var CompanyInfoTemp: Record "Company Information";
    TempSalesLine2: Record "Sales Line" temporary;
    NumberOfLines2: Integer;
    OnLineNumber2: Integer;
    LeadTimeT: Text;
}
