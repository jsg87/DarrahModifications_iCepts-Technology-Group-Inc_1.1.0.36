PageExtension 50142 ICPPostedPurchaseRcptSubform extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        //Unsupported feature: Property Modification (SourceExpr) on ""Requested Receipt Date"(Control 18)".
        //Unsupported feature: Property Modification (Name) on ""Requested Receipt Date"(Control 18)".
        //Unsupported feature: Property Modification (SourceExpr) on ""Promised Receipt Date"(Control 28)".
        //Unsupported feature: Property Modification (Name) on ""Promised Receipt Date"(Control 28)".
        //Unsupported feature: Property Modification (SourceExpr) on ""Lead Time Calculation"(Control 30)".
        //Unsupported feature: Property Modification (Name) on ""Lead Time Calculation"(Control 30)".
        //Unsupported feature: Property Deletion (Visible) on ""Requested Receipt Date"(Control 18)".
        //Unsupported feature: Property Deletion (Visible) on ""Promised Receipt Date"(Control 28)".
        //Unsupported feature: Property Deletion (Visible) on ""Job No."(Control 32)".
        addafter(Quantity)
        {
            field("Inspection Checklist"; Rec."Inspection Checklist")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Inspec. Checklist Complete"; Rec."Inspec. Checklist Complete")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Requested Receipt Date")
        {
            field("Requested Shipment Date"; Rec."Requested Shipment Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Promised Receipt Date")
        {
            field("Actual Shipping Time"; Rec."Actual Shipping Time")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Expected Receipt Date")
        {
            field("Adj. Ship Date"; Rec."Adj. Ship Date")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Adj. Delivery Date"; Rec."Adj. Delivery Date")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        moveafter("Bin Code"; "Job No.")
        moveafter("Qty. Rcd. Not Invoiced"; "Lead Time Calculation")
    }
    actions
    {
        //Unsupported feature: Property Modification (Level) on "Dimensions(Action 1901741704)".
        //Unsupported feature: Property Modification (Level) on "Comments(Action 1902740304)".
        //Unsupported feature: Property Modification (Level) on "ItemTrackingEntries(Action 1905987604)".
        //Unsupported feature: Property Modification (Level) on "ItemInvoiceLines(Action 1903645704)".
        addafter(DocumentLineTracking)
        {
            action("UpdateInspectionList")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Update Inspection List';

                trigger OnAction()
                var
                    InspecCheck: Record "Posted Inspection CheckList";
                    InvtSetup: Record "Inventory Setup";
                    Item: Record Item;
                    InspecCheckList: page "Posted Inspection Check. List";
                    DE13Text000: label 'Quantity has been fully received.';
                begin
                    if Rec.Quantity > 0 then begin
                        Clear(InspecCheckList);
                        InspecCheck.SetRange("Document No.", Rec."Document No.");
                        InspecCheck.SetRange("Document Line No.", Rec."Line No.");
                        //DE62 START
                        if not InspecCheck.FindFirst then begin
                            InspecCheck.Init;
                            InspecCheck."Document No.":=Rec."Document No.";
                            InspecCheck."Document Line No.":=Rec."Line No.";
                            InspecCheck."Order No.":=Rec."Order No.";
                            InspecCheck."Item No.":=Rec."No.";
                            InspecCheck."Vendor No.":=Rec."Buy-from Vendor No.";
                            InspecCheck."Posting Date":=Rec."Posting Date";
                            if InvtSetup.Get then begin
                                InspecCheck."Visual Inspection":=InvtSetup."Quality Assurance Tech.";
                                InspecCheck."Dimensional Inspection":=InvtSetup."Quality Assurance Tech.";
                                InspecCheck."Approval of Disposition":=InvtSetup."Quality Assurance Tech.";
                                InspecCheck."QA Notification":=InvtSetup."Quality Assurance Tech.";
                            end;
                            InspecCheck.Insert(true);
                            if Item.Get(Rec."No.")then InspecCheck.CopyLinks(Item);
                            Commit;
                        end;
                        //DE62 FINISH
                        //DE62.1 START
                        if Item.Get(Rec."No.")then begin
                            InspecCheck.DeleteLinks;
                            InspecCheck.CopyLinks(Item);
                            Commit;
                        end;
                        //DE62.1 FINISH
                        Page.RunModal(Page::"Posted Inspection Checklist", InspecCheck);
                        Rec.CalcFields("Inspection Checklist", "Inspec. Checklist Complete");
                    end
                    else
                        Message(DE13Text000);
                end;
            }
        }
    }
}
