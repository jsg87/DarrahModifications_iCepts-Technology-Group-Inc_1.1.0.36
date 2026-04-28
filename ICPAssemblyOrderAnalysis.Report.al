report 50010 ICPAssemblyOrderAnalysis
{
    ApplicationArea = All;
    Caption = 'Assembly Order Analysis Report';
    RDLCLayout = './Layouts/ICPAssemblyOrderAnalysis.rdlc';
    DefaultLayout = RDLC;
    UsageCategory = History;

    dataset
    {
        dataitem(PostedAssemblyHeader; "Posted Assembly Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "Assemble to Order", "Posting Date", "Item No.", "No.";

            /*
            column(AssemNo; "No.")
            {
            }
            */
            dataitem("PostedAssemblyLine"; "Posted Assembly Line")
            {
                DataItemLink = "Document No."=field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");

                trigger OnPreDataItem()
                begin
                    LaborHours:=0;
                    LaborAmount:=0;
                    MachineHours:=0;
                    MachineAmount:=0;
                    OutsideServQty:=0;
                    OutsideServAmt:=0;
                    OverHead:=0;
                    TransportAmt:=0;
                    ComponentAmt:=0;
                    TotalAssmOrd:=0;
                end;
                trigger OnAfterGetRecord()
                var
                    ResourceT: Record Resource;
                    ResoureTypeEnum: Enum "Resource Type";
                    myInt: Integer;
                begin
                    //case PostedAssemblyLine.Type of
                    if PostedAssemblyLine.type = PostedAssemblyLine.type::Item then begin
                        // PostedAssemblyLine.Type::Item:
                        //    begin
                        ComponentAmt+=PostedAssemblyLine."Cost Amount";
                        TotalAssmOrd+=PostedAssemblyLine."Cost Amount";
                    end
                    else if PostedAssemblyLine.type = PostedAssemblyLine.type::Resource then begin
                            //PostedAssemblyLine.Type::Resource:
                            If ResourceT.get(PostedAssemblyLine."No.")then begin
                                case ResourceT.Type of ResoureTypeEnum::Person: begin
                                    LaborHours+=PostedAssemblyLine.Quantity;
                                    LaborAmount+=PostedAssemblyLine."Cost Amount";
                                    TotalAssmOrd+=PostedAssemblyLine."Cost Amount";
                                end;
                                /*If ResourceT.Type = ResoureTypeEnum::Person then begin
                                        LaborHours += PostedAssemblyLine.Quantity;
                                        LaborAmount += PostedAssemblyLine."Cost Amount";
                                        TotalAssmOrd += PostedAssemblyLine."Cost Amount";
                                        */
                                //end;
                                /*if ResourceT.Type = ResoureTypeEnum::Machine then begin
                                        MachineHours += PostedAssemblyLine.Quantity;
                                        MachineAmount += PostedAssemblyLine."Cost Amount";
                                        TotalAssmOrd += PostedAssemblyLine."Cost Amount";
                                        */
                                //end;
                                ResoureTypeEnum::Machine: begin
                                    MachineHours+=PostedAssemblyLine.Quantity;
                                    MachineAmount+=PostedAssemblyLine."Cost Amount";
                                    TotalAssmOrd+=PostedAssemblyLine."Cost Amount";
                                end;
                                ResoureTypeEnum::"Outside Processing": begin
                                    OutsideServQty+=PostedAssemblyLine.Quantity;
                                    OutsideServAmt+=PostedAssemblyLine."Cost Amount";
                                    TotalAssmOrd+=PostedAssemblyLine."Cost Amount";
                                end;
                                ResoureTypeEnum::Overhead: begin
                                    OutsideServQty+=PostedAssemblyLine.Quantity;
                                    OutsideServAmt+=PostedAssemblyLine."Cost Amount";
                                    TotalAssmOrd+=PostedAssemblyLine."Cost Amount";
                                end;
                                ResoureTypeEnum::Transport: begin
                                    TransportAmt+=PostedAssemblyLine."Cost Amount";
                                    TotalAssmOrd+=PostedAssemblyLine."Cost Amount";
                                end;
                                end; // end case resourceenum
                            /*
                                    if ResourceT.Type = ResoureTypeEnum::"Outside Processing" then begin
                                        OutsideServQty += PostedAssemblyLine.Quantity;
                                        OutsideServAmt += PostedAssemblyLine."Cost Amount";
                                        TotalAssmOrd += PostedAssemblyLine."Cost Amount";
                                    end;
                                    if ResourceT.Type = ResoureTypeEnum::Overhead then begin
                                        OverHead += PostedAssemblyLine."Cost Amount";
                                        TotalAssmOrd += PostedAssemblyLine."Cost Amount";
                                    end;
                                    if ResourceT.Type = ResoureTypeEnum::Transport then begin
                                        TransportAmt += PostedAssemblyLine."Cost Amount";
                                        TotalAssmOrd += PostedAssemblyLine."Cost Amount";
                                    end;
                                    */
                            end;
                        end; //endif type
                end; //begin function
            }
            dataitem(PrintPage; Integer)
            {
                DataItemTableView = sorting(Number)where(Number=const(1));

                column(reportDate; Today)
                {
                }
                column(UserNameText; UserID)
                {
                }
                column(AssemblyNo; PostedAssemblyHeader."No.")
                {
                }
                column(AssembletoOrder; PostedAssemblyHeader."Assemble to Order")
                {
                }
                column(ItemNo; PostedAssemblyHeader."Item No.")
                {
                }
                column(PostingDate; PostedAssemblyHeader."Posting Date")
                {
                }
                column(AONo; PostedAssemblyHeader."Order No.")
                {
                }
                column(AsmblyQty; PostedAssemblyHeader.Quantity)
                {
                }
                column(AssemType; PostedAssemblyHeader."Assemble to Order")
                {
                }
                column(SaleOrdNo; SaleOrdNo)
                {
                }
                column(CustomerSell2Name; CustomerName)
                {
                }
                column(LaborHours; LaborHours)
                {
                }
                column(MachineHours; MachineHours)
                {
                }
                column(OutsideServQty; OutsideServQty)
                {
                }
                column(LaborAmount; LaborAmount)
                {
                }
                column(MachineAmount; MachineAmount)
                {
                }
                column(OutsideServAmt; OutsideServAmt)
                {
                }
                column(OverHead; OverHead)
                {
                }
                column(TransportAmt; TransportAmt)
                {
                }
                column(ComponentAmt; ComponentAmt)
                {
                }
                column(TotalAssmOrd; TotalAssmOrd)
                {
                }
                column(TotalItemAmtExclTax; TotalItemAmtExclTax)
                {
                }
                column(TotalItemQtySold; TotalItemQtySold)
                {
                }
                column(ItemTotalCost; ItemTotalCost)
                {
                }
                column(TotalActualCost; TotalActualCost)
                {
                }
                column(CostPerPcs; CostPerPcs)
                {
                }
                column(ProfitAmt; ProfitAmt)
                {
                }
                column(ProfitMargin; ProfitMargin)
                {
                }
            }
            trigger OnAfterGetRecord()
            begin
                SaleOrdNo:=GetShipmentNo(PostedAssemblyHeader."No.");
                CustomerName:='';
                TotalItemAmtExclTax:=0;
                TotalItemQtySold:=0;
                ItemTotalCost:=0;
                CostPerPcs:=0;
                ProfitAmt:=0;
                ProfitMargin:=0;
                PostedAssemblyHeader.CalcFields("Assemble to Order");
                TotalActualCost:=PostedAssemblyHeader."Cost Amount";
                if PostedAssemblyHeader."Assemble to Order" then begin
                    CalculateSales(SaleOrdNo, PostedAssemblyHeader."Item No.");
                    ProfitAmt:=TotalItemAmtExclTax - TotalActualCost;
                    if TotalItemAmtExclTax <> 0 then ProfitMargin:=(ProfitAmt / TotalItemAmtExclTax) * 100;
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
    //message('Total records %1 updated.', RCount)
    end;
    var RCount: Integer;
    SaleOrdNo: Text;
    CustomerName: text;
    LaborHours: Decimal;
    LaborAmount: Decimal;
    MachineHours: Decimal;
    MachineAmount: Decimal;
    OutsideServQty: Decimal;
    OutsideServAmt: Decimal;
    OverHead: Decimal;
    TransportAmt: Decimal;
    ComponentAmt: Decimal;
    TotalItemAmtExclTax: Decimal;
    TotalItemQtySold: Decimal;
    ItemTotalCost: Decimal;
    TotalActualCost: Decimal;
    CostPerPcs: Decimal;
    ProfitAmt: Decimal;
    ProfitMargin: Decimal;
    reportDate: Date;
    UserNameText: Text;
    TotalAssmOrd: Decimal;
    local procedure GetShipmentNo(PostedAsmOrderNo: Code[20]): Code[20]var
        PostedAssembleToOrderLink: Record "Posted Assemble-to-Order Link";
    begin
        if PostedAssembleToOrderLink.Get(PostedAssembleToOrderLink."Assembly Document Type"::Assembly, PostedAsmOrderNo)then begin
            if PostedAssembleToOrderLink."Document Type" = PostedAssembleToOrderLink."Document Type"::"Sales Shipment" then exit(PostedAssembleToOrderLink."Order No.");
            exit('');
        end;
    end;
    local procedure CalculateSales(pSaleOrderNo: Code[20]; pItemNo: code[20]): Code[20]var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        InvoiceFound: Boolean;
    begin
        InvoiceFound:=false;
        SalesInvoiceHeader.RESET;
        SalesInvoiceHeader.SETRANGE("Order No.", pSaleOrderNo);
        IF SalesInvoiceHeader.FindFirst()THEN begin
            CustomerName:=SalesInvoiceHeader."Sell-to Customer Name";
            InvoiceFound:=TRUE;
            SalesInvoiceLine.reset;
            SalesInvoiceLine.setrange("Document No.", SalesInvoiceHeader."No.");
            SalesInvoiceLine.setrange(type, SalesInvoiceLine.type::Item);
            SalesInvoiceLine.setrange("No.", pItemNo);
            SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
            IF SalesInvoiceLine.FindFirst()then begin
                TotalItemAmtExclTax+=SalesInvoiceLine.GetLineAmountExclVAT();
                TotalItemQtySold+=SalesInvoiceLine.Quantity;
                ItemTotalCost:=SalesInvoiceLine.Quantity * SalesInvoiceLine."Unit Cost";
                CostPerPcs:=SalesInvoiceLine."Unit Cost";
            end;
        end;
        IF NOT InvoiceFound THEN begin
            SalesHeader.RESET;
            SalesHeader.SETRANGE("Document Type", SalesHeader."Document Type"::Order);
            SalesHeader.SETRANGE("No.", pSaleOrderNo);
            IF SalesHeader.FINDFIRST then begin
                CustomerName:=SalesHeader."Sell-to Customer Name";
                SalesLine.RESET;
                SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
                SalesLine.SETRANGE("Document No.", SalesHeader."No.");
                SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                salesline.setrange("No.", pItemNo);
                if SalesLine.FindFirst()then begin
                    TotalItemAmtExclTax:=SalesLine.CalcLineAmount();
                    TotalItemQtySold:=SalesLine.Quantity;
                    ItemTotalCost:=SalesLine.Quantity * SalesLine."Unit Cost";
                    CostPerPcs:=SalesLine."Unit Cost";
                end;
            end;
        end;
    end;
}
