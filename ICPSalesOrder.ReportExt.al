reportextension 50004 ICPSalesOrder extends 10075
{
    RDLCLayout = './Layouts/ICPSalesOrder.rdl';

    dataset
    {
        Add("Sales Header")
        {
            column(ISOTag; CompanyInfo."Footer Picture")
            {
            }
            Column(Shipment_Method_Code; "Shipment Method Code")
            {
            }
            column(Shipping_Agent_Service_Code; "Shipping Agent Service Code")
            {
            }
            Column(Shipping_Agent_Code; "Shipping Agent Code")
            {
            }
            Column(Cust__Shipping_Acct__No_; "Cust. Shipping Acct. No.")
            {
            }
            column(Payment_Terms_Code; "Payment Terms Code")
            {
            }
        }
        Add(SalesLine)
        {
            column(DE_Promised_Shipment_Date; TempSalesLine2."DE Promised Shipment Date")
            {
            }
        }
        modify("Sales Line")
        {
        trigger OnAfterPreDataItem() //Add 01.06.25 dxd begin
        begin
            TempSalesLine2.Reset();
            TempSalesLine2.DeleteAll();
        end; //Add 01.06.25 dxd end
        trigger OnAfterAfterGetRecord()
        var
            SalesCommentLine: Record "Sales Comment Line"; //01.06.25
            HighestLineNo2: Integer; //01.06.25
        begin
            TempSalesLine2:="Sales Line";
            HighestLineNo2:="Sales Line"."Line No."; //01.06.25
            TempSalesLine2.insert();
            //01.06.25 
            SalesCommentLine.RESET;
            SalesCommentLine.SetCurrentKey("Document Type", "No.", "Document Line No.");
            SalesCommentLine.SetRange("Document Type", SalesCommentLine."Document Type"::Order);
            SalesCommentLine.SetRange("No.", "Sales Line"."Document No.");
            SalesCommentLine.SetRange("Document Line No.", "Sales Line"."Line No.");
            SalesCommentLine.SetRange("Print On Order Confirmation", true);
            IF SalesCommentLine.FindSet()THEN begin
                repeat TempSalesLine2.Init();
                    TempSalesLine2."Document Type":="Sales Line"."Document Type";
                    TempSalesLine2."Document No.":="Sales Line"."Document No.";
                    TempSalesLine2."Line No.":=HighestLineNo2 + 10;
                    HighestLineNo2:=TempSalesLine2."Line No.";
                    IF StrLen(SalesCommentLine.Comment) <= MaxStrLen(TempSalesLine2.Description)then TempSalesLine2.Description:=SalesCommentLine.Comment
                    ELSE
                        TempSalesLine2.Description:=CopyStr(SalesCommentLine.Comment, 1, MaxStrLen(TempSalesLine2.Description));
                    TempSalesLine2."Description 2":='';
                    TempSalesLine2."DE Promised Shipment Date":=0D;
                    TempSalesLine2.Insert()UNTIL SalesCommentLine.Next() = 0;
            end;
        //end of adding 01.06.25
        end;
        }
        modify(salesLine)
        {
        trigger OnAfterPreDataItem()
        Begin
            NumberofLines2:=TempSalesLine2.count;
            onLineNumber2:=0;
        End;
        trigger OnAfterAfterGetRecord()
        begin
            if onLineNumber2 < NumberofLines2 then begin
                onLineNumber2:=OnLineNumber2 + 1;
                if onLineNumber2 = 1 then TempSalesLine2.Find('-')
                else
                    TempSalesLine2.Next();
            end;
        end;
        }
        modify("Sales Header")
        {
        trigger OnBeforePreDataItem()
        begin
            CompanyInfo.get;
            CompanyInfo.CalcFields("Footer Picture");
        end;
        }
    }
    var CompanyInfo: Record "Company Information";
    TempSalesLine2: Record "Sales Line" temporary;
    NumberofLines2: Integer;
    onLineNumber2: Integer;
}
