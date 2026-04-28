Report 50115 "Adjust Ledger Inv. No Qty"
{
    // DE6.6 Added Gen. Prod. Posting Group as a filter
    //       Added option to print to Excel
    // DE6.8 Widened item no. field
    // DE19 Jan 27 2012, Jane Feger - Corrected problem with printing to excel from RTC
    // DE Feb 25 2016 - Cloned report 10139 to create this one.  Modified to only show items with zero quantity but with remaining value
    // //ACC DE73 9.18.2018 - Curtis -- Modified report layout to display Inventory Values < 0
    //                                  (see Visibleflag3 Expression in layout)
    // //ACC DE80 6.14.2019 - Curtis -- Cloned report 50093 "Inventory Valuation No Qty" and then modified to processing only.This new
    //                                  report fixes Item Ledger Entries for Positive or Negative adjustments that throw off the Item
    //                                  Ledger do to price adjustments. This saves a ton of time that it would take to manually adjust
    //                                  these which was very frustrating to the Client.
    Caption = 'Adjust Ledger Entries for Inv. No Qty';
    ProcessingOnly = true;
    UsageCategory = ReportsandAnalysis;
    UseRequestPage = true;

    dataset
    {
        dataitem(Item; Item)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Gen. Prod. Posting Group", "Inventory Posting Group", "Costing Method", "Location Filter", "Variant Filter";

            column(ReportForNavId_1;1)
            {
            }
            dataitem("Item Ledger Entry"; "Item Ledger Entry")
            {
                DataItemLink = "Item No."=field("No."), "Global Dimension 1 Code"=field("Global Dimension 1 Filter"), "Global Dimension 2 Code"=field("Global Dimension 2 Filter"), "Location Code"=field("Location Filter"), "Variant Code"=field("Variant Filter");
                DataItemTableView = sorting("Item No.", "Variant Code", "Location Code", "Posting Date");

                column(ReportForNavId_2;2)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    AdjustItemLedgEntryToAsOfDate("Item Ledger Entry");
                    RemainingQty:="Remaining Quantity";
                    //IF RemainingQty <> 0 THEN
                    //  CurrReport.SKIP;
                    if ShowACY then InventoryValue:="Cost Amount (Actual) (ACY)"
                    else
                        InventoryValue:="Cost Amount (Actual)";
                    TotInvValue:=TotInvValue + InventoryValue; //DE19
                    TotRemQty:=TotRemQty + RemainingQty; //DE19
                end;
                trigger OnPostDataItem()
                begin
                    if(TotInvValue <> 0) and (TotRemQty = 0)then AddItemToArray(Item."No.");
                    //DE6.6 START
                    if false then begin
                        //IF RemainingQty = 0 THEN Commented 2/15/12 by Jane Feger
                        if TotRemQty = 0 then //Added 2/15/12 by Jane Feger
 UnitCost:=0
                        else
                            //  UnitCost := InventoryValue / RemainingQty;
                            UnitCost:=TotInvValue / TotRemQty;
                    end;
                end;
                trigger OnPreDataItem()
                begin
                    SetRange("Posting Date", 0D, AsOfDate);
                    TotInvValue:=0; //DE19
                    TotRemQty:=0; //DE19
                end;
            }
            trigger OnAfterGetRecord()
            begin
                gvItemCounter+=1;
                if false then begin
                    if not InvPostingGroup.Get("Inventory Posting Group")then Clear(InvPostingGroup);
                end;
                if gvItemCounter MOD 10 = 0 then begin
                    gvPercentageComplete:=ROUND((gvItemCounter / Item.Count) * 10000, 1);
                    gvDialogWindow.Update(1, gvPercentageComplete);
                    Sleep(10);
                end;
            end;
            trigger OnPostDataItem()
            begin
                gvDialogWindow.Close;
            end;
            trigger OnPreDataItem()
            begin
                SetRange("Date Filter", 0D, Today);
                gvDialogWindow.Open('Processing Progress @1@@@@@@@@@@@@\\' + 'Gathering List of Items with Inventory Valuation No Qty');
            end;
        }
    }
    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(AsOfDate; AsOfDate)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'As Of Date';
                    }
                    field(ShowVariants; ShowVariants)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Breakdown by Variants';
                    }
                    field(ShowLocations; ShowLocations)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Breakdown by Location';
                    }
                    field(ShowACY; ShowACY)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Use Additional Reporting Currency';
                    }
                    field(PrintToExcel; PrintToExcel)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Print To Excel?';
                    }
                    field(MinAmount; MinAmount)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Do not print if less than';
                    }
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
    trigger OnPostReport()
    var
        i: Integer;
        lvItemLedgerEntryT: Record "Item Ledger Entry";
        CU22: Codeunit "Item Jnl.-Post Line";
        ApplicationsForm: Page "View Applied Entries";
        lvCounter1: Integer;
        ItemCount1: Integer;
        lvLedgerPercentageComplete: Decimal;
        lvLedgerDialogWindow: Dialog;
        lvLedgerItemCounter: Integer;
    begin
        for i:=1 to ArrayLen(ItemArray)do begin
            if ItemArray[i] <> '' then ItemCount1+=1
            else
                i:=ArrayLen(ItemArray);
        end;
        WriteLogfileWDateTimestamp(Format(ItemCount1) + ' Item(s) Found');
        gvDialogWindow.Open('Processing Progress @1@@@@@@@@@@@@\\' + 'Processing Items for Inventory Valuation No Qty\\' + 'Processing Item: @2@@@@@@@@@@@@@@@@');
        Sleep(10);
        for i:=1 to ArrayLen(ItemArray)do begin
            if ItemArray[i] <> '' then begin
                WriteLogfileWDateTimestamp('Processing Item: ' + ItemArray[i]);
                gvPercentageComplete:=ROUND((i / ArrayLen(ItemArray)) * 10000, 1);
                gvDialogWindow.Update(1, gvPercentageComplete);
                gvDialogWindow.Update(2, ItemArray[i]);
                Sleep(10);
                lvItemLedgerEntryT.Reset;
                lvItemLedgerEntryT.SetFilter("Item No.", ItemArray[i]);
                lvItemLedgerEntryT.SetRange("Entry Type", lvItemLedgerEntryT."entry type"::"Positive Adjmt.", lvItemLedgerEntryT."entry type"::"Negative Adjmt.");
                if lvItemLedgerEntryT.Find('-')then begin
                    lvCounter1:=0;
                    WriteLogfileWDateTimestamp('     Processing ' + Format(lvItemLedgerEntryT.Count) + ' Item Ledger Entries found for "Positive or Negative" adjustments for Item ' + ItemArray[i]);
                    lvLedgerDialogWindow.Open('Processing Progress @1@@@@@@@@@@@@\\' + 'Processing ' + Format(lvItemLedgerEntryT.Count) + ' Ledger Entries for Item ' + ItemArray[i]);
                    Sleep(10);
                    repeat lvItemLedgerEntryT."Ledger Inv. No Qty Adjusted":=true;
                        CU22.ReApply(lvItemLedgerEntryT, lvItemLedgerEntryT."Entry No.");
                        ApplicationsForm.SetRecordToShow(lvItemLedgerEntryT, CU22, false);
                        ApplicationsForm.LookupMode:=true;
                        ApplicationsForm.ApplyRec;
                        lvCounter1+=1;
                        if lvCounter1 > 10 then begin
                            lvLedgerPercentageComplete:=ROUND((lvCounter1 / lvItemLedgerEntryT.Count) * 10000, 1);
                            lvLedgerDialogWindow.Update(1, lvLedgerPercentageComplete);
                            Sleep(10);
                            lvCounter1:=0;
                        end;
                    until lvItemLedgerEntryT.Next = 0;
                    lvLedgerDialogWindow.Close;
                //MESSAGE(FORMAT(lvItemLedgerEntryT."Entry No."));
                end;
            end
            else
            begin
                i:=ArrayLen(ItemArray);
            end;
        end;
        gvDialogWindow.Close;
        WriteLogfileWDateTimestamp('Starting Report "Adjust Cost - Item Entries"');
        Report.RunModal(Report::"Adjust Cost - Item Entries", false);
        WriteLogfileWDateTimestamp('Finished Report "Adjust Cost - Item Entries"');
        WriteLogfileWDateTimestamp('Processing Complete');
        Message('DONE');
    end;
    trigger OnPreReport()
    begin
        Deletefile(txtLogfilepath);
        Grouping:=(Item.FieldCaption("Inventory Posting Group") = Item.CurrentKey);
        if AsOfDate = 0D then Error(Text000);
        if ShowLocations and not ShowVariants then if not "Item Ledger Entry".SetCurrentkey("Item No.", "Location Code")then Error(Text001, "Item Ledger Entry".TableCaption, "Item Ledger Entry".FieldCaption("Item No."), "Item Ledger Entry".FieldCaption("Location Code"));
        if Item.GetFilter("Date Filter") <> '' then Error(Text002, Item.FieldCaption("Date Filter"), Item.TableCaption);
    /*
        CompanyInformation.GET;
        ItemFilter := Item.GETFILTERS;
        ShowFootnote := FALSE;
        GLSetup.GET;
        IF GLSetup."Additional Reporting Currency" = '' THEN
          ShowACY := FALSE
        ELSE BEGIN
          Currency.GET(GLSetup."Additional Reporting Currency");
          Currency.TESTFIELD("Amount Rounding Precision");
          Currency.TESTFIELD("Unit-Amount Rounding Precision");
        END;
        */
    end;
    var GLSetup: Record "General Ledger Setup";
    ItemLedgerEntry2: Record "Item Ledger Entry";
    CompanyInformation: Record "Company Information";
    ItemApplnEntry: Record "Item Application Entry";
    ValueEntry: Record "Value Entry";
    InvPostingGroup: Record "Inventory Posting Group";
    Currency: Record Currency;
    Location: Record Location;
    ItemVariant: Record "Item Variant";
    ItemCostMgt: Codeunit ItemCostManagement;
    ItemFilter: Text[250];
    InventoryValue: Decimal;
    UnitCost: Decimal;
    ShowFootnote: Boolean;
    ShowVariants: Boolean;
    ShowLocations: Boolean;
    Debug: Boolean;
    ShowACY: Boolean;
    AsOfDate: Date;
    RemainingQty: Decimal;
    Text000: label 'You must enter an As Of Date.';
    Text001: label 'If you want to show Locations without also showing Variants, you must add a new key to the %1 table which starts with the %2 and %3 fields.';
    Text002: label 'Do not set a %1 on the %2.  Use the As Of Date on the Option tab instead.';
    Text003: label 'Quantities and Values As Of %1';
    Text004: label '%1 %2 (%3)';
    Text005: label '%1 %2 (%3) Total';
    Text006: label 'All Inventory Values are shown in %1.';
    Text007: label 'No Variant';
    Text008: label 'No Location';
    Sorting: Text[250];
    InvPostingGroupNNC: Record "Inventory Posting Group";
    Grouping: Boolean;
    DEText101: label 'Data';
    DEText102: label 'Inventory Valuation';
    DEText103: label 'Company Name';
    DEText104: label 'Report No.';
    DEText105: label 'Report Name';
    DEText106: label 'User ID';
    DEText107: label 'Date / Time';
    DEText108: label 'Filters:';
    "--DE--": Integer;
    ExcelBuf: Record "Excel Buffer" temporary;
    PrintToExcel: Boolean;
    TotInvValue: Decimal;
    TotRemQty: Decimal;
    MinAmount: Decimal;
    "-- DE80 --": Integer;
    ItemArray: array[1024]of Code[20];
    StartDate: Date;
    gvPercentageComplete: Decimal;
    gvDialogWindow: Dialog;
    gvItemCounter: Integer;
    txtLogfilepath: label 'C:\Users\Public\Documents\Adjust_Ledger_Inv_No_Qty_Log.txt';
    local procedure AdjustItemLedgEntryToAsOfDate(var ItemLedgEntry: Record "Item Ledger Entry")
    var
        ItemApplnEntry: Record "Item Application Entry";
        ValueEntry: Record "Value Entry";
        ItemLedgEntry2: Record "Item Ledger Entry";
        InvoicedValue: Decimal;
        InvoicedValueACY: Decimal;
        ExpectedValue: Decimal;
        ExpectedValueACY: Decimal;
    begin
        with ItemLedgEntry do begin
            // adjust remaining quantity
            "Remaining Quantity":=Quantity;
            if Positive then begin
                ItemApplnEntry.Reset;
                ItemApplnEntry.SetCurrentkey("Inbound Item Entry No.", "Item Ledger Entry No.", "Outbound Item Entry No.", "Cost Application");
                ItemApplnEntry.SetRange("Inbound Item Entry No.", "Entry No.");
                ItemApplnEntry.SetRange("Posting Date", 0D, AsOfDate);
                ItemApplnEntry.SetFilter("Outbound Item Entry No.", '<>%1', 0);
                ItemApplnEntry.SetFilter("Item Ledger Entry No.", '<>%1', "Entry No.");
                if ItemApplnEntry.Find('-')then repeat if ItemLedgEntry2.Get(ItemApplnEntry."Item Ledger Entry No.") and (ItemLedgEntry2."Posting Date" <= AsOfDate)then "Remaining Quantity":="Remaining Quantity" + ItemApplnEntry.Quantity;
                    until ItemApplnEntry.Next = 0;
            end
            else
            begin
                ItemApplnEntry.Reset;
                ItemApplnEntry.SetCurrentkey("Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application", "Transferred-from Entry No.");
                ItemApplnEntry.SetRange("Item Ledger Entry No.", "Entry No.");
                ItemApplnEntry.SetRange("Outbound Item Entry No.", "Entry No.");
                ItemApplnEntry.SetRange("Posting Date", 0D, AsOfDate);
                if ItemApplnEntry.Find('-')then repeat if ItemLedgEntry2.Get(ItemApplnEntry."Inbound Item Entry No.") and (ItemLedgEntry2."Posting Date" <= AsOfDate)then "Remaining Quantity":="Remaining Quantity" - ItemApplnEntry.Quantity;
                    until ItemApplnEntry.Next = 0;
            end;
            // calculate adjusted cost of entry
            ValueEntry.Reset;
            ValueEntry.SetCurrentkey("Item Ledger Entry No.", "Entry Type");
            ValueEntry.SetRange("Item Ledger Entry No.", "Entry No.");
            ValueEntry.SetRange("Posting Date", 0D, AsOfDate);
            if ValueEntry.Find('-')then repeat ExpectedValue:=ExpectedValue + ValueEntry."Cost Amount (Expected)";
                    ExpectedValueACY:=ExpectedValueACY + ValueEntry."Cost Amount (Expected) (ACY)";
                    InvoicedValue:=InvoicedValue + ValueEntry."Cost Amount (Actual)";
                    InvoicedValueACY:=InvoicedValueACY + ValueEntry."Cost Amount (Actual) (ACY)";
                until ValueEntry.Next = 0;
            "Cost Amount (Actual)":=ROUND(InvoicedValue + ExpectedValue);
            "Cost Amount (Actual) (ACY)":=ROUND(InvoicedValueACY + ExpectedValueACY, Currency."Amount Rounding Precision");
        end;
    end;
    local procedure CalcAvgCostForVarLocCombo(ItemLedgEntry: Record "Item Ledger Entry"): Decimal var
        Item2: Record Item;
        AverageCost: Decimal;
        AverageCostACY: Decimal;
    begin
        Item2.Copy(Item);
        if ShowVariants then Item2.SetRange("Variant Filter", ItemLedgEntry."Variant Code");
        if ShowLocations then Item2.SetRange("Location Filter", ItemLedgEntry."Location Code");
        ItemCostMgt.CalculateAverageCost(Item2, AverageCost, AverageCostACY);
        if ShowACY then exit(AverageCostACY)
        else
            exit(AverageCost);
    end;
    local procedure CalcAvgCostForItem(): Decimal var
        Item2: Record Item;
        AverageCost: Decimal;
        AverageCostACY: Decimal;
    begin
        Item2.Copy(Item);
        ItemCostMgt.CalculateAverageCost(Item2, AverageCost, AverageCostACY);
        if ShowACY then exit(AverageCostACY)
        else
            exit(AverageCost);
    end;
    procedure AddItemToArray(ItemNoToAdd: Code[20])
    var
        i: Integer;
    begin
        for i:=1 to ArrayLen(ItemArray)do begin
            if ItemArray[i] = '' then begin
                ItemArray[i]:=ItemNoToAdd;
                i:=ArrayLen(ItemArray);
            end;
        end;
    end;
    procedure Deletefile(FileToDelete: Text[250])
    var
        DeleteResults: Boolean;
    begin
    /* BCUpgrade DRS 
         //deletes the passed filename (need to include full path)
         if FILE.Exists(FileToDelete) then begin
           DeleteResults := FILE.Erase(FileToDelete);
           if DeleteResults then begin
               //the delete succeeded
           end else begin
               //the delete failed, handle it
           end;
         end; */
    end;
    procedure WriteLogfileWDateTimestamp(LineIn: Text[250])
    var
        TextFil: File;
    begin
    /* BCUpgrade DRS 
         if not FILE.Exists(txtLogfilepath) then begin    //Create the file if it does not exist
            TextFil.Create(txtLogfilepath);
            TextFil.Close;
          end;
          TextFil.WriteMode(true);
          TextFil.TextMode(true);
          TextFil.Open(txtLogfilepath);
          TextFil.SEEK(TextFil.LEN);
          TextFil.Write(Format(CurrentDatetime) + ' - ' + LineIn);
          TextFil.Close; */
    end;
}
