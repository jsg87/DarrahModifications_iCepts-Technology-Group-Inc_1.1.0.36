Report 50095 "ICPUpdateJobItemCost"
{
    // //JM6.09  See code on Job Ledger Entry - OnAfterGetRecord
    //           Checking to see if the item is Inventory Value Zero, so skip it if it is.
    //           I.e. no update if the item is set as inventory Value Zero.
    //           This stops the process from zeroing out the Job Ledger entries cost.
    // //JM6.2.12  Jan. 24, 2012 - Julia Baxter:  Added permissions to modify the value entry table
    Caption = 'Update Job Item Cost';
    Permissions = TableData "Job Ledger Entry"=rm,
        TableData "Value Entry"=rm;
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = where(Status=filter(<>Completed));
            RequestFilterFields = "No.";

            column(ReportForNavId_1;1)
            {
            }
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No."=field("No.");
                DataItemTableView = sorting(Type, "Entry Type", "Country/Region Code", "Source Code", "Posting Date")where(Type=filter(=Item), "Entry Type"=filter(=Usage));
                RequestFilterFields = "Posting Date";

                column(ReportForNavId_2;2)
                {
                }
                dataitem("Item Ledger Entry"; "Item Ledger Entry")
                {
                    DataItemLink = "Entry No."=field("Ledger Entry No.");

                    column(ReportForNavId_3;3)
                    {
                    }
                    trigger OnAfterGetRecord()
                    var
                        AddCurrencyFactor: Decimal;
                        JobLedgerEntryCostValue: Decimal;
                        JobLedgerEntryCostValueACY: Decimal;
                        ValueEntry: Record "Value Entry";
                        ValueEntry2: Record "Value Entry";
                    begin
                        ValueEntry.SetCurrentkey("Job No.", "Job Task No.", "Document No.");
                        ValueEntry.SetRange("Job No.", "Job Ledger Entry"."Job No.");
                        ValueEntry.SetRange("Job Task No.", "Job Ledger Entry"."Job Task No.");
                        ValueEntry.SetRange("Job Ledger Entry No.", "Job Ledger Entry"."Entry No.");
                        ValueEntry.SetRange("Item Ledger Entry No.", "Item Ledger Entry"."Entry No.");
                        ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."item ledger entry type"::"Negative Adjmt.");
                        ValueEntry.SetRange("Document Type", ValueEntry."document type"::"Purchase Invoice");
                        if not ValueEntry.FindFirst then begin
                            "Item Ledger Entry".CalcFields("Cost Amount (Expected)", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual)", "Cost Amount (Actual) (ACY)");
                            JobLedgerEntryCostValue:="Cost Amount (Expected)" + "Cost Amount (Actual)";
                            JobLedgerEntryCostValueACY:="Cost Amount (Expected) (ACY)" + "Cost Amount (Actual) (ACY)";
                            if "Job Ledger Entry"."Total Cost (LCY)" <> -JobLedgerEntryCostValue then begin
                                //Update Total Costs
                                "Job Ledger Entry"."Total Cost (LCY)":=-JobLedgerEntryCostValue;
                                if "Job Ledger Entry"."Currency Code" = '' then "Job Ledger Entry"."Total Cost":=-JobLedgerEntryCostValue
                                else
                                    "Job Ledger Entry"."Total Cost":=-JobLedgerEntryCostValue * "Job Ledger Entry"."Currency Factor";
                                if JobLedgerEntryCostValueACY <> 0 then "Job Ledger Entry"."Additional-Currency Total Cost":=-JobLedgerEntryCostValueACY;
                                //Update Unit Costs
                                "Job Ledger Entry"."Unit Cost (LCY)":="Job Ledger Entry"."Total Cost (LCY)" / "Job Ledger Entry".Quantity;
                                "Job Ledger Entry"."Unit Cost":="Job Ledger Entry"."Total Cost" / "Job Ledger Entry".Quantity;
                                "Job Ledger Entry".Adjusted:=true;
                                "Job Ledger Entry"."DateTime Adjusted":=CurrentDatetime;
                                "Job Ledger Entry".Modify;
                                NoOfJobLedgEntry:=NoOfJobLedgEntry + 1;
                            end;
                        end
                        else
                        begin
                            ValueEntry.SetRange(Adjustment, false);
                            if ValueEntry.FindFirst then begin
                                JobLedgerEntryCostValue:=ValueEntry."Cost Amount (Actual)";
                                JobLedgerEntryCostValueACY:=ValueEntry."Cost Amount (Actual) (ACY)";
                                ValueEntry2.SetCurrentkey("Item Ledger Entry No.", "Entry Type");
                                ValueEntry2.SetRange("Item Ledger Entry No.", "Item Ledger Entry"."Entry No.");
                                ValueEntry2.SetRange("Document No.", ValueEntry."Document No.");
                                ValueEntry2.SetRange("Item Ledger Entry Type", ValueEntry."item ledger entry type"::"Negative Adjmt.");
                                ValueEntry2.SetRange("Document Type", ValueEntry."document type"::"Purchase Invoice");
                                ValueEntry2.SetRange(Adjustment, true);
                                if ValueEntry2.FindSet then begin
                                    repeat JobLedgerEntryCostValue:=JobLedgerEntryCostValue + ValueEntry2."Cost Amount (Actual)";
                                        JobLedgerEntryCostValueACY:=JobLedgerEntryCostValueACY + ValueEntry2."Cost Amount (Actual) (ACY)";
                                        if ValueEntry2."Job Ledger Entry No." = 0 then begin
                                            ValueEntry2."Job No.":=ValueEntry."Job No.";
                                            ValueEntry2."Job Task No.":=ValueEntry."Job Task No.";
                                            ValueEntry2."Job Ledger Entry No.":=ValueEntry."Job Ledger Entry No.";
                                            ValueEntry2.Modify;
                                        end;
                                    until ValueEntry2.Next = 0;
                                    if "Job Ledger Entry"."Total Cost (LCY)" <> -JobLedgerEntryCostValue then begin
                                        //Update Total Costs
                                        "Job Ledger Entry"."Total Cost (LCY)":=-JobLedgerEntryCostValue;
                                        if "Job Ledger Entry"."Currency Code" = '' then "Job Ledger Entry"."Total Cost":=-JobLedgerEntryCostValue
                                        else
                                            "Job Ledger Entry"."Total Cost":=-JobLedgerEntryCostValue * "Job Ledger Entry"."Currency Factor";
                                        if JobLedgerEntryCostValueACY <> 0 then "Job Ledger Entry"."Additional-Currency Total Cost":=-JobLedgerEntryCostValueACY;
                                        //Update Unit Costs
                                        "Job Ledger Entry"."Unit Cost (LCY)":="Job Ledger Entry"."Total Cost (LCY)" / "Job Ledger Entry".Quantity;
                                        "Job Ledger Entry"."Unit Cost":="Job Ledger Entry"."Total Cost" / "Job Ledger Entry".Quantity;
                                        "Job Ledger Entry".Adjusted:=true;
                                        "Job Ledger Entry"."DateTime Adjusted":=CurrentDatetime;
                                        "Job Ledger Entry".Modify;
                                        NoOfJobLedgEntry:=NoOfJobLedgEntry + 1;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    trigger OnPreDataItem()
                    begin
                        "Item Ledger Entry".LockTable;
                    end;
                }
                trigger OnAfterGetRecord()
                begin
                    //JM6.09 begin
                    if ItemT.Get("No.")then begin
                        if ItemT."Inventory Value Zero" = true then CurrReport.Skip;
                    end;
                //JM6.09 end
                end;
                trigger OnPreDataItem()
                begin
                    "Job Ledger Entry".LockTable;
                end;
            }
            trigger OnPostDataItem()
            begin
                if HideResult = false then begin
                    if NoOfJobLedgEntry <> 0 then Message(Text001 + StrSubstNo(Text002, NoOfJobLedgEntry))
                    else
                        Message(Text003);
                end;
            end;
            trigger OnPreDataItem()
            begin
                NoOfJobLedgEntry:=0;
                Job.LockTable;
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
    var Text001: label 'The Job Ledger Entry item costs have now been updated to equal the related item ledger entry actual costs.';
    NoOfJobLedgEntry: Integer;
    Text002: label '\\Number of Job Ledger Entries modified = %1.';
    Text003: label 'There were no job ledger entries that needed to be updated.';
    HideResult: Boolean;
    "--JM6.09--": Integer;
    ItemT: Record Item;
    procedure SetProperties(SuppressSummary: Boolean)
    begin
        HideResult:=SuppressSummary;
    end;
}
