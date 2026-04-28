PageExtension 50122 ICPPurchaseOrderSubform extends "Purchase Order Subform"
{
    layout
    {
        //Unsupported feature: Property Modification (SourceExpr) on ""Requested Receipt Date"(Control 34)".
        //Unsupported feature: Property Modification (Name) on ""Requested Receipt Date"(Control 34)".
        //Unsupported feature: Property Modification (SourceExpr) on ""Promised Receipt Date"(Control 90)".
        //Unsupported feature: Property Modification (Name) on ""Promised Receipt Date"(Control 90)".
        //Unsupported feature: Property Modification (SourceExpr) on ""Lead Time Calculation"(Control 96)".
        //Unsupported feature: Property Modification (Name) on ""Lead Time Calculation"(Control 96)".
        //Unsupported feature: Property Deletion (Visible) on ""Bin Code"(Control 102)".
        //Unsupported feature: Property Deletion (Editable) on ""Tax Liable"(Control 1480000)".
        //Unsupported feature: Property Deletion (Visible) on ""Job No."(Control 126)".
        //Unsupported feature: Property Deletion (Visible) on ""Job Task No."(Control 128)".
        //Unsupported feature: Property Deletion (Visible) on ""Requested Receipt Date"(Control 34)".
        //Unsupported feature: Property Deletion (Visible) on ""Promised Receipt Date"(Control 90)".
        modify("Planned Receipt Date")
        {
            Visible = false;
        }
        modify("Requested Receipt Date")
        {
            Visible = true;
        }
        //Unsupported feature: Property Deletion (Visible) on ""Lead Time Calculation"(Control 96)".
        //Unsupported feature: Property Deletion (Visible) on ""Inbound Whse. Handling Time"(Control 98)".
        addafter("Drop Shipment")
        {
            field("Sales Order No."; Rec."Sales Order No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Sales Order Line No."; Rec."Sales Order Line No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Inv. Disc. Amount to Invoice")
        {
            field("Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Qty. to Receive")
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
            field("Vend Ackn Shipment Date"; Rec."Vend Ackn Shipment Date")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Actual Shipping Time"; Rec."Actual Shipping Time")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Promised Receipt Date")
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
        moveafter("Job Line Disc. Amount (LCY)"; "Order Date")
    }
    actions
    {
        addafter(DeferralSchedule)
        {
            action(UpdateInspectionCheckList)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Update Inspection Check List';

                trigger OnAction()
                var
                    InspecCheck: Record "Inspection Checklist";
                    InvtSetup: Record "Inventory Setup";
                    Item: Record Item;
                    DE13Text000: label 'Quantity has been fully received.';
                begin
                    //DE13 START
                    if Rec."Outstanding Quantity" > 0 then begin
                        InspecCheck.SetRange("Document No.", Rec."Document No.");
                        InspecCheck.SetRange("Document Line No.", Rec."Line No.");
                        if not InspecCheck.FindFirst then begin
                            InspecCheck.Init();
                            InspecCheck."Document No.":=Rec."Document No.";
                            InspecCheck."Document Line No.":=Rec."Line No.";
                            //DE62 START
                            if InvtSetup.Get then begin
                                InspecCheck."Visual Inspection":=InvtSetup."Quality Assurance Tech.";
                                InspecCheck."Dimensional Inspection":=InvtSetup."Quality Assurance Tech.";
                                InspecCheck."Approval of Disposition":=InvtSetup."Quality Assurance Tech.";
                                InspecCheck."QA Notification":=InvtSetup."Quality Assurance Tech.";
                            end;
                            //DE62 FINISH
                            InspecCheck.Insert(true);
                            Rec.GetItem;
                            InspecCheck.CopyLinks(Item);
                            Commit;
                        end;
                        if ISSERVICETIER()then Page.RunModal(Page::"Inspection Checklist", InspecCheck)
                        else
                            Page.RunModal(Page::"Inspection Checklist", InspecCheck);
                        Rec.CalcFields("Inspection Checklist");
                    end
                    else
                        Message(DE13Text000);
                    if Rec."Outstanding Quantity" > 0 then if InspecCheck.FindFirst then if(InspecCheck.Disposition = InspecCheck.Disposition::"Returned for Rework (Explain Below)") or (InspecCheck.Disposition = InspecCheck.Disposition::"Rejected (Explain Below)")then begin
                                if InvtSetup.Get then if(Rec."Location Code" <> InvtSetup."Quality Assurance Location") and (InvtSetup."Quality Assurance Location" <> '')then Rec."Location Code":=InvtSetup."Quality Assurance Location"; //No validate done here-for receiving use only-no price update
                            end;
                    Rec.CalcFields("Inspec. Checklist Complete"); //DE35
                //DE13 FINISH
                end;
            }
            group("Print Labels")
            {
                Caption = 'Print Labels';

                action("<Action1240070010>")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Print Item Label';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        PrintItemLabel: Report "Item Labels";
                    begin
                        //DE63 START
                        if(Rec.Type = Rec.Type::Item) and (Rec."No." <> '')then begin
                            Clear(PrintItemLabel);
                            Item.SetRange("No.", Rec."No.");
                            PrintItemLabel.SetTableview(Item);
                            PrintItemLabel.RunModal;
                        end;
                    //DE63 FINISH
                    end;
                }
                action("Print Item Label Simple")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Print Item Label Simple';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        PrintItemLabelSim: Report "Item Labels Simple";
                    begin
                        //DE63 START
                        if(Rec.Type = Rec.Type::Item) and (Rec."No." <> '')then begin
                            Clear(PrintItemLabelSim);
                            Item.SetRange("No.", Rec."No.");
                            PrintItemLabelSim.SetTableview(Item);
                            PrintItemLabelSim.RunModal;
                        end;
                    //DE63 FINISH
                    end;
                }
                action("Print Item Label Half Sheet")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Print Item Label Half Sheet';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        PrintItemLabelHalf: Report "Item Labels Half Sheet";
                    begin
                        //DE63 START
                        if(Rec.Type = Rec.Type::Item) and (Rec."No." <> '')then begin
                            Clear(PrintItemLabelHalf);
                            Item.SetRange("No.", Rec."No.");
                            PrintItemLabelHalf.SetTableview(Item);
                            PrintItemLabelHalf.RunModal;
                        end;
                    //DE63 FINISH
                    end;
                }
                action("Print Item Label Full Sheet")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Print Item Label Full Sheet';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        PrintItemLabelFull: Report "Item Labels Full Sheet";
                    begin
                        //DE63 START
                        if(Rec.Type = Rec.Type::Item) and (Rec."No." <> '')then begin
                            Clear(PrintItemLabelFull);
                            Item.SetRange("No.", Rec."No.");
                            PrintItemLabelFull.SetTableview(Item);
                            PrintItemLabelFull.RunModal;
                        end;
                    //DE63 FINISH
                    end;
                }
            }
        }
    }
    trigger OnClosePage()
    var
        PurchaseLines: record "Purchase Line";
        PurchaseHeaderInfo: Record "Purchase Header";
        TotalItemAmount: Decimal;
    begin
        if PurchaseHeaderInfo.Get(Rec."Document Type", Rec."Document No.")then begin
            PurchaseHeaderInfo.CalcFields("Minimum Order Amt.");
            If PurchaseHeaderInfo."Minimum Order Amt." <> 0 then begin
                PurchaseLines.SetRange("Document Type", rec."Document Type"::Order);
                PurchaseLines.SetRange("Document No.", rec."Document No.");
                PurchaseLines.SetRange(Type, rec.Type::Item);
                If PurchaseLines.FindSet()then repeat if PurchaseLines.Type = PurchaseLines.Type::Item then TotalItemAmount+=PurchaseLines.Amount;
                    until PurchaseLines.Next() = 0;
                If TotalItemAmount < PurchaseHeaderInfo."Minimum Order Amt." then Message('Vendor Mimimum Order Amount has not been reached. Please Update Line Items to reach the Minimum Order Amount!');
            end;
        end;
    End;
}
