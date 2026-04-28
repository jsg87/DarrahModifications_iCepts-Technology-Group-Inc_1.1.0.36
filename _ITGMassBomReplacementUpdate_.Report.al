Report 50143 "ITGMassBomReplacementUpdate"
{
    /*
    iCepts WRW 02/07/25 - RFM10563 - Mass Bom Component Item Replacement
    */
    ApplicationArea = Basic, Suite;
    Caption = 'Mass BOM Component Replacement Audit Update';
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem("Bom Component"; "Bom Component")
        {
            DataItemTableView = sorting("Parent Item No.", "Line No.");

            trigger OnAfterGetRecord()
            var
            begin
                Window.Update(1, "Parent Item No.");
                Window.Update(2, "Line No.");
                TotalRecordsCounter+=1;
                BomComponentCopy:="Bom Component";
                If "No." <> ComponentItemNo then CurrReport.Skip;
                //If ("Quantity per" <> QuantityPer) and (QuantityPer <> 0) then
                //CurrReport.Skip;
                Item.Reset;
                If Item.get(NewComponentItemNo)then;
                "No.":=NewComponentItemNo;
                //if QuantityPer <> 0 then
                //"Quantity per" := NewQuantityPer;
                Description:=Item.Description;
                Modify();
                UpdateMassBOMReplacementAuditrecord("Bom Component", BomComponentCopy);
                TotalItemReplacementCounter+=1;
            end;
            trigger OnPreDataItem()
            begin
                SetRange("No.", ComponentItemNo);
                //if QuantityPer <> 0 then
                //Setfilter("Quantity per", '=%1', QuantityPer);
                Window.Open(Text001 + Text002 + Text003);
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

                    field(ComponentItemNo; ComponentItemNo)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Component Item No.';
                        TableRelation = Item;
                        ToolTip = 'Specifies the Original Component Item No. in a BOM to be replaced.';

                        trigger OnValidate()
                        begin
                            if not(Item.get(ComponentItemNo))then Error(Text010);
                            if not(Item.Type = Item.Type::Inventory)then error(Text012);
                        end;
                    }
                    field(NewComponentItemNo; NewComponentItemNo)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'New Component Item No.';
                        TableRelation = Item;
                        ToolTip = 'Specifies the New Component Item No. that Replaces the Original Component Item No.';

                        trigger OnValidate()
                        begin
                            if not(Item.get(NewComponentItemNo))then Error(Text010);
                            if NewComponentItemNo = ComponentItemNo then error(Text011);
                        end;
                    }
                /*
                        field(Quantityper; QuantityPer)
                        {
                            Caption = 'Quantity per';
                            DecimalPlaces = 0 : 5;
                            MinValue = 0;
                            ToolTip = 'Specifies the Original Quantity Per amount in a BOM to be replaced.';

                            trigger OnValidate()
                            begin
                                if QuantityPer < 0 then
                                    Error(QtyPerCannotBeNegativeErr);
                            end;
                        }
                        field(NewQuantityper; NewQuantityPer)
                        {
                            Caption = 'New Quantity per';
                            DecimalPlaces = 0 : 5;
                            MinValue = 0;
                            ToolTip = 'Specifies the New Quantity Per Amount that Replaces the Original Quantity Per Amount.';

                            trigger OnValidate()
                            begin
                                if NewQuantityPer < 0 then
                                    Error(QtyPerCannotBeNegativeErr);
                            end;
                        }
                        */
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
    trigger OnPreReport()
    var
    begin
    end;
    trigger OnPostReport()
    var
    begin
        message('Total records Read (%1), Total records updated (%2).', TotalRecordsCounter, TotalItemReplacementCounter)end;
    var BomComponentCopy: Record "BOM Component" temporary;
    Item: Record Item;
    ComponentItemNo: Code[20];
    NewComponentItemNo: Code[20];
    QuantityPer: Decimal;
    NewQuantityPer: Decimal;
    Window: Dialog;
    Text001: label 'Replacing Bom Components...\\';
    Text002: label 'Parent Item No.     #1####################\';
    Text003: label 'Line No.       #2#######';
    Text004: label 'There are no records that require Replacement of the BOM Component/Quantity Per values.';
    MovementCounter: Integer;
    Text010: label 'BOM Component Item No. does not exist';
    Text011: label 'New BOM Component Item No. cannot be the same as the Original BOM Component Item No.';
    Text012: label 'BOM Component Item No. must be Type = Inventory';
    QtyPerCannotBeNegativeErr: Label 'Quantity per cannot be negative.';
    TotalRecordsCounter: Integer;
    TotalItemReplacementCounter: Integer;
    local procedure UpdateMassBOMReplacementAuditrecord(BC: Record "Bom Component"; BCC: Record "BOM Component" temporary)
    var
        MBCA: Record ITGMassBomComponentAudit;
        Item: Record Item;
    begin
        Item.Reset;
        If Item.get(BCC."No.")then;
        MBCA.Init;
        MBCA."Parent Item No.":=BCC."Parent Item No.";
        MBCA."Line No.":=BCC."Line No.";
        MBCA.Type:=BCC.Type;
        MBCA."No.":=BCC."No.";
        MBCA."Assembly BOM":=BCC."Assembly BOM";
        MBCA.Description:=BCC.Description;
        MBCA."Unit of Measure Code":=BCC."Unit of Measure Code";
        MBCA."Quantity per":=BCC."Quantity per";
        MBCA.Position:=BCC.Position;
        MBCA."Position 2":=BCC."Position 2";
        MBCA."Position 3":=BCC."Position 3";
        MBCA."Machine No.":=BCC."Machine No.";
        MBCA."Lead-Time Offset":=BCC."Lead-Time Offset";
        MBCA."BOM Description":=BCC."BOM Description";
        MBCA."Resource Usage Type":=BCC."Resource Usage Type";
        MBCA."Variant Code":=BCC."Variant Code";
        MBCA."Installed in Line No.":=BCC."Installed in Line No.";
        MBCA."Installed in Item No.":=BCC."Installed in Item No.";
        MBCA."MFG Notes":=BCC."MFG Notes";
        MBCA."Replacement No.":=BC."No.";
        MBCA."Replacement No. Description":=BC.Description;
        //MBCA."Replacement Quantity per" := BC."Quantity per";
        MBCA."User ID":=UserId;
        MBCA."Date/Time Stamp":=CurrentDateTime();
        MBCA.Insert();
    end;
    procedure InitializeRequest(tComponentItemNo: Code[20]; tNewComponentItemNo: Code[20]) //; tQuantityPer: Decimal; tNewQuantityPer: Decimal)
    begin
        ComponentItemNo:=tComponentItemNo;
        NewComponentItemNo:=tNewComponentItemNo;
    //QuantityPer := tQuantityPer;
    //NewQuantityPer := tNewQuantityPer;
    end;
}
