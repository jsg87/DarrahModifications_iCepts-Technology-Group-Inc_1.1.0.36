report 50127 ICPStandardATOLabel
{
    RDLCLayout = './Layouts/ICPStandardATOLabel.rdl';
    DefaultLayout = RDLC;

    dataset
    {
        dataitem(AssemblyHeader; "Assembly Header")
        {
            DataItemTableView = SORTING("Document Type", "No.");
            RequestFilterFields = "No.", "Document Type", "Item No.";

            column(AssembletoOrder; "Assemble to Order")
            {
            }
            column(AssembledQuantity; "Assembled Quantity")
            {
            }
            column(Description; Description)
            {
            }
            column(Description2; "Description 2")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(No; "No.")
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(BinCode; "Bin Code")
            {
            }
            column(DocumentType; "Document Type")
            {
            }
            column(SalesDocNo; SalesDocNo)
            {
            }
            column(CustomerName; SalesHeader."Bill-to Name")
            {
            }
            trigger OnAfterGetRecord()
            var
                ATOLink: Record "Assemble-to-Order Link";
            begin
                Clear(SalesDocNo);
                "Document Type":="Document Type"::Order;
                if ATOLink.Get("Document Type", "No.")then SalesDocNo:=ATOLink."Document No.";
                if SalesHeader.Get("Document Type", SalesDocNo)then SalesHeader."Bill-to Name":=SalesHeader."Bill-to Name";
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

                    field(SaleHeaderNo; SalesHeader."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Order Number';
                        ToolTip = 'Sales Order Number for the Assembly to Order';
                        ShowMandatory = true;
                    }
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
    trigger OnPreReport()
    begin
    // AssemblyHeader."Document Type" := AssemblyHeader."Document Type"::Order;
    // SalesHeader.Get;
    end;
    var SalesDocNo: Code[20];
    SalesHeader: Record "Sales Header";
}
