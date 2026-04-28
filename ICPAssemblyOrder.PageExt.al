pageextension 50050 ICPAssemblyOrder extends "Assembly Order"
{
    actions
    {
        addafter(Action80)
        {
            action("Print Assembly Order Label")
            {
                ApplicationArea = Suite;
                Caption = 'Standard Assembly Order Label';
                Image = "Report";
                ToolTip = 'Print Assembly Order Label';

                trigger OnAction()
                var
                    AssemblyOrder: Record "Assembly Header";
                    AssemblyOrderRec: Record "Assembly Header";
                    AssemblyOrderReport: Report ICPStandardATOLabel;
                begin
                    // AssemblyOrder := Rec;
                    // AssemblyOrder.SetRecFilter();
                    // REPORT.RunModal(REPORT::ICPStandardATOLabel, true, false, AssemblyOrder);
                    AssemblyOrderRec.reset;
                    AssemblyOrderRec.SetRange("No.", rec."No.");
                    AssemblyOrderRec.SetRange("Document Type", rec."Document Type");
                    AssemblyOrderRec.SetRange("Item No.", rec."Item No.");
                    Clear(AssemblyOrderReport);
                    AssemblyOrderReport.SetTableView(AssemblyOrderRec);
                    AssemblyOrderReport.RunModal();
                end;
            }
            action("Print Assembly Order Serial Number Labels")
            {
                ApplicationArea = Suite;
                Caption = 'Standard Assembly Order Serial Number Labels';
                Image = "Report";
                ToolTip = 'Print Assembly Order Serial Number Labels';

                trigger OnAction()
                var
                    AssemblyOrderReport: Report ICPSerialNumberTrackLabel;
                    ItemLedgerRec: Record "Item Ledger Entry";
                    ReservationEntryRec: Record "Reservation Entry";
                begin
                    //   ItemLedgerRec.reset;
                    //    ItemLedgerRec.SetRange("Order No.", rec."No.");
                    //    ItemLedgerRec.SetRange("Order Type", ItemLedgerRec."Order Type"::Assembly);
                    //    ItemLedgerRec.SetRange("Item No.", rec."Item No.");
                    ReservationEntryRec.reset;
                    ReservationEntryRec.SetRange("Source ID", rec."No.");
                    ReservationEntryRec.SetRange("Item No.", rec."Item No.");
                    clear(AssemblyOrderReport);
                    AssemblyOrderReport.SetTableView(ReservationEntryRec);
                    AssemblyOrderReport.RunModal();
                end;
            }
        }
    }
}
