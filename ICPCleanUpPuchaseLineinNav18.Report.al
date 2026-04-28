report 50012 ICPCleanUpPuchaseLineinNav18
{
    ProcessingOnly = true;
    ApplicationArea = All;
    Caption = 'ICPCleanUpPuchaseLineinNav18';
    UsageCategory = History;

    dataset
    {
        dataitem(PurchaseHeader; "Purchase Header")
        {
            DataItemTableView = sorting("Document Type", "No.");
            RequestFilterFields = "Document Type", "Document Date", "No.";

            dataitem(PurchaseLine; "Purchase Line")
            {
                DataItemLink = "Document Type"=field("Document Type"), "Document No."=field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                trigger OnAfterGetRecord()
                var
                    myInt: Integer;
                begin
                    if PurchaseLine."Document Type" = PurchaseLine."Document Type"::Order then begin
                        PurchaseLine."Quantity Invoiced":="Quantity Received";
                        PurchaseLine."Qty. Rcd. Not Invoiced":=0;
                        RCount+=1;
                        PurchaseLine.Modify();
                    end
                    else if PurchaseLine."Document Type" = PurchaseLine."Document Type"::"Return Order" then begin
                            PurchaseLine."Quantity Invoiced":="Return Qty. Shipped";
                            PurchaseLine."Return Qty. Shipped Not Invd.":=0;
                            RCount+=0;
                            PurchaseLine.Modify();
                        end;
                end;
            }
            trigger OnPreDataItem()
            begin
                RCount:=0;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    trigger OnPostReport()
    begin
        message('Total records %1 updated.', RCount)end;
    var RCount: Integer;
}
