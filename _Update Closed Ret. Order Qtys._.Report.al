Report 50096 "Update Closed Ret. Order Qtys."
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            //BCUpdate DRS code won't compile DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const("Return Order"), "Sales Return Closed" = const(Yes), "Sales Return Closed-not Posted" = const(No));
            RequestFilterFields = "No.";

            column(ReportForNavId_1;1)
            {
            }
            dataitem(SalesLine; "Sales Line")
            {
                DataItemLink = "Document Type"=field("Document Type"), "Document No."=field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                column(ReportForNavId_2;2)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if(Quantity = 0)then exit;
                    SalesLine."Shipment Date":="Sales Header"."Posting Date";
                    SalesLine."Quantity Invoiced":=SalesLine."Quantity Invoiced" + SalesLine."Qty. to Invoice";
                    SalesLine."Qty. Invoiced (Base)":=SalesLine."Qty. Invoiced (Base)" + SalesLine."Qty. to Invoice (Base)";
                    if SalesLine."Qty. to Invoice" <> 0 then begin
                        SalesLine."Prepmt Amt Deducted":=SalesLine."Prepmt Amt Deducted" + SalesLine."Prepmt Amt to Deduct";
                        SalesLine."Prepmt VAT Diff. Deducted":=SalesLine."Prepmt VAT Diff. Deducted" + SalesLine."Prepmt VAT Diff. to Deduct";
                        SalesLine."Prepmt. Amount Inv. (LCY)":=ROUND(ROUND(ROUND(SalesLine."Unit Price" * (SalesLine.Quantity - SalesLine."Quantity Shipped"), Currency."Amount Rounding Precision") * (1 - SalesLine."Line Discount %" / 100), Currency."Amount Rounding Precision") * SalesLine."Prepayment %" / 100, Currency."Amount Rounding Precision");
                        SalesLine."Prepmt Amt to Deduct":=SalesLine."Prepmt. Amt. Inv." - SalesLine."Prepmt Amt Deducted";
                        SalesLine."Prepmt VAT Diff. to Deduct":=0;
                    end;
                    "Outstanding Quantity":=0;
                    "Outstanding Qty. (Base)":=0;
                    "Qty. to Invoice":=0;
                    "Qty. to Invoice (Base)":=0;
                    "Return Qty. Rcd. Not Invd.":=0;
                    "Ret. Qty. Rcd. Not Invd.(Base)":=0;
                    "Return Rcd. Not Invd.":=0;
                    "Return Rcd. Not Invd. (LCY)":=0;
                    "Return Qty. to Receive":=0;
                    "Return Qty. to Receive (Base)":=0;
                    "Return Qty. Received":=Quantity;
                    "Return Qty. Received (Base)":="Quantity (Base)";
                    "Quantity Invoiced":=Quantity;
                    "Qty. Invoiced (Base)":="Quantity (Base)";
                    SalesLine.Modify;
                end;
            }
            trigger OnPreDataItem()
            begin
                Currency.Get;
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
    var TempPrePmtAmtToDeduct: Decimal;
    Currency: Record "General Ledger Setup";
}
