Report 50088 "Update Res Led Entry"
{
    Permissions = TableData "Res. Ledger Entry"=rm;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Res. Ledger Entry"; "Res. Ledger Entry")
        {
            DataItemTableView = sorting("Entry No.")where("Entry Type"=const(Sale));
            RequestFilterFields = "Entry No.";

            column(ReportForNavId_1;1)
            {
            }
            trigger OnAfterGetRecord()
            begin
                //DE41 START
                if GenPostSetup.Get("Gen. Bus. Posting Group", "Gen. Prod. Posting Group")then begin
                    if "Total Price" < 0 then "Posted Sales Account":=GenPostSetup."Sales Account"
                    else
                        "Posted Sales Account":=GenPostSetup."Sales Credit Memo Account";
                    if("Posted Sales Account" > '39999') and ("Posted Sales Account" < '50000')then "Include in Sales":=true;
                //   MODIFY;
                end;
                if CopyStr("Document No.", 1, 2) = 'I-' then begin
                    SalesInvLine.Reset;
                    SalesInvLine.SetRange("Document No.", "Document No.");
                    SalesInvLine.SetRange(Type, SalesInvLine.Type::Resource);
                    SalesInvLine.SetRange("No.", "Resource No.");
                    if Description <> '' then SalesInvLine.SetRange(Description, Description);
                    SalesInvLine.SetRange(Quantity, -Quantity);
                    SalesInvLine.SetRange(Amount, -"Total Price");
                    if SalesInvLine.FindFirst then begin
                        "Salesperson 1 Code":=SalesInvLine."Salesperson 1 Code";
                        "Salesperson 2 Code":=SalesInvLine."Salesperson 2 Code";
                        "Salesperson 1 Comm.":=SalesInvLine."Salesperson 1 Comm.";
                        "Salesperson 2 Comm.":=SalesInvLine."Salesperson 2 Comm.";
                        "Discount Amount":=SalesInvLine."Inv. Discount Amount" + SalesInvLine."Line Discount Amount";
                        "Document Line No.":=SalesInvLine."Line No.";
                        "Document Type":="document type"::"Sales Invoice";
                    end
                    else
                        CurrReport.Skip;
                end
                else if CopyStr("Document No.", 1, 2) = 'CM' then begin
                        SalesCrMemoLine.Reset;
                        SalesCrMemoLine.SetRange("Document No.", "Document No.");
                        SalesCrMemoLine.SetRange(Type, SalesCrMemoLine.Type::Resource);
                        SalesCrMemoLine.SetRange("No.", "Resource No.");
                        if Description <> '' then SalesCrMemoLine.SetRange(Description, Description);
                        SalesCrMemoLine.SetRange(Quantity, Quantity);
                        SalesCrMemoLine.SetRange(Amount, "Total Price");
                        if SalesCrMemoLine.FindFirst then begin
                            "Salesperson 1 Code":=SalesCrMemoLine."Salesperson 1 Code";
                            "Salesperson 2 Code":=SalesCrMemoLine."Salesperson 2 Code";
                            "Salesperson 1 Comm.":=SalesCrMemoLine."Salesperson 1 Comm.";
                            "Salesperson 2 Comm.":=SalesCrMemoLine."Salesperson 2 Comm.";
                            "Discount Amount":=-SalesCrMemoLine."Inv. Discount Amount" + -SalesCrMemoLine."Line Discount Amount";
                            "Document Line No.":=SalesCrMemoLine."Line No.";
                            "Document Type":="document type"::"Sales Credit Memo";
                        end
                        else
                            CurrReport.Skip;
                    end
                    else
                        CurrReport.Skip;
                Modify;
            //DE41 FINISH
            end;
            trigger OnPreDataItem()
            begin
                int:=1;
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
    var GenPostSetup: Record "General Posting Setup";
    SalesInvLine: Record "Sales Invoice Line";
    SalesCrMemoLine: Record "Sales Cr.Memo Line";
    int: Integer;
}
