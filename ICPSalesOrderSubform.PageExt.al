pageextension 50235 ICPSalesOrderSubform extends "Sales Order Subform"
{
    layout
    {
        modify("Planned Delivery Date")
        {
            Visible = false;
        }
        modify("Planned Shipment Date")
        {
            Visible = false;
        }
        modify("Promised Delivery Date")
        {
            Visible = false;
        }
        addafter("Shipment Date")
        {
            field("DE Promised Shipment Date"; Rec."DE Promised Shipment Date")
            {
                ApplicationArea = Basic, Suite;
            }
            field("DE Planned Shipment Date"; Rec."DE Planned Shipment Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    actions
    {
        addafter("F&unctions")
        {
            action("Print Assembly Order Label")
            {
                ApplicationArea = Suite;
                Caption = 'Standard Assembly Order Label';
                Image = "Report";
                ToolTip = 'Print Assembly Order Label';

                trigger OnAction()
                var
                    AssemblyOrderRec: Record "Assembly Header";
                    AssemblyOrderReport: Report ICPStandardATOLabel;
                begin
                    AssemblyOrderRec.reset;
                    //  AssemblyOrderRec.SetRange("No.", rec."Document No.");
                    AssemblyOrderRec.SetRange("Document Type", rec."Document Type");
                    AssemblyOrderRec.SetRange("Item No.", rec."No.");
                    Clear(AssemblyOrderReport);
                    AssemblyOrderReport.SetTableView(AssemblyOrderRec);
                    AssemblyOrderReport.RunModal();
                end;
            }
        }
    }
}
