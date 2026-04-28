PageExtension 50204 ICPItemList extends "Item List"
{
    layout
    {
        //Unsupported feature: Property Modification (SourceExpr) on ""Vendor Item No."(Control 67)".
        //Unsupported feature: Property Modification (Name) on ""Vendor Item No."(Control 67)".
        //09.29.23 RFM10344 Add Supply Factbox, Demand Factbox dxd
        //10.06.23 Show Description 2 on page
        modify("Description 2") //show Description 2 on page dxd 10.06.23
        {
            Visible = true;
            Enabled = true;
        }
        addafter(Description)
        {
            /* Removed. Will be on new BC version 07.25.23
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = Basic, Suite;
            }*/
            //07.25.23
            field("Eng. Description"; Rec."Eng. Description")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Common Item No."; Rec."Common Item No.")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Assembly Policy")
        {
            field("Inventory Value Zero"; Rec."Inventory Value Zero")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Control1906840407)
        {
            part(ItemPicture; "Item Picture")
            {
                ApplicationArea = All;
                Caption = 'Picture';
                SubPageLink = "No."=field("No."), "Date Filter"=field("Date Filter"), "Global Dimension 1 Filter"=field("Global Dimension 1 Filter"), "Global Dimension 2 Filter"=field("Global Dimension 2 Filter"), "Location Filter"=field("Location Filter"), "Drop Shipment Filter"=field("Drop Shipment Filter"), "Variant Filter"=field("Variant Filter");
            }
            part(Control1000000110; "Compliance Factbox")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Compliance';
                SubPageLink = "Item No."=field("No.");
                SubPageView = sorting("Item No.");
            }
            part(Supply; ICPItemSupplyFactbox) //RFM10344 09.29.23
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Supply';
                SubPageLink = "No."=field("No.");
                SubPageView = sorting("No.");
            }
            part(Demand; ICPItemDemandFactbox) //RFM10344 09.29.23
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Demand';
                SubPageLink = "No."=field("No.");
                SubPageView = sorting("No.");
            }
        }
        moveafter(Description; "Description 2") //10.06.23 dxd
    }
    actions
    {
        modify(Translations)
        {
            Visible = false;
        }
        addafter("E&xtended Texts")
        {
            action("<Action1240070015>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Attach Document';
                Image = MailAttachment;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    RecordLink: Record "Record Link";
                    RecRef: RecordRef;
                    RecLinkDocList: Page "Record Link Documents List";
                begin
                    RecRef.GetTable(Rec);
                    RecordLink.SetRange("Record ID", RecRef.RecordId);
                    RecLinkDocList.SetTableview(RecordLink);
                    RecLinkDocList.Run;
                end;
            }
        }
        addafter("Ledger E&ntries")
        {
            action("Ledger Entries &Descending")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Ledger Entries &Descending';
                Image = ItemLedger;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemLedgerEntryT: Record "Item Ledger Entry";
                    OK: Boolean;
                begin
                    //DE
                    ItemLedgerEntryT.SetCurrentkey("Item No.", "Posting Date");
                    ItemLedgerEntryT.SetRange("Item No.", Rec."No.");
                    OK:=ItemLedgerEntryT.Ascending(false);
                    if ItemLedgerEntryT.FindFirst then Page.Run(Page::"Item Ledger Entries", ItemLedgerEntryT)end;
            }
        }
        addafter(Orders)
        {
            group("Job Manager")
            {
                Caption = 'Job Manager';

                group(ActionGroup1000000052)
                {
                    Caption = 'Reports';

                    action(Action1000000105)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - List';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item List";
                    }
                    action("Item List")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item List';
                    }
                    action("Item Labels")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Labels';

                        trigger OnAction()
                        var
                            Item: Record Item;
                        begin
                            //DE63
                            Item.SetRange("No.", Rec."No.");
                            Report.RunModal(Report::"Item Labels", true, false, Item);
                        end;
                    }
                    action("Item Labels Simple")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Labels Simple';

                        trigger OnAction()
                        var
                            Item: Record Item;
                        begin
                            //DE63
                            Item.SetRange("No.", Rec."No.");
                            Report.RunModal(Report::"Item Labels Simple", true, false, Item);
                        end;
                    }
                    action("<Action1240070008>")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Labels Half Sheet';

                        trigger OnAction()
                        var
                            Item: Record Item;
                        begin
                            //DE63
                            Item.SetRange("No.", Rec."No.");
                            Report.RunModal(Report::"Item Labels Half Sheet", true, false, Item);
                        end;
                    }
                    action("Item Labels Full Sheet")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Labels Full Sheet';

                        trigger OnAction()
                        var
                            Item: Record Item;
                        begin
                            //DE63
                            Item.SetRange("No.", Rec."No.");
                            Report.RunModal(Report::"Item Labels Full Sheet", true, false, Item);
                        end;
                    }
                    action("<Action1900430206>")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item/Vendor Catalog';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item/Vendor Catalog";
                    }
                    action(Action1000000098)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Phys. Inventory List';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Phys. Inventory List";
                    }
                    action(Action1000000097)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Price List';
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "List Price Sheet";

                        trigger OnAction()
                        var
                            Item: Record Item;
                        begin
                        end;
                    }
                    action(Action1000000096)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory Cost and Price List';
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Item Cost and Price List";
                    }
                    action(Action1000000095)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Top 10 List';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Top __ Inventory Items";
                    }
                    action("Where Used (Top Level)")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Where Used (Top Level)';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Where-Used (Top Level)";
                    }
                    action(Action1000000093)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Quantity Explosion of BOM';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Quantity Explosion of BOM";
                    }
                    action(Action1000000092)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Compare List';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Compare List";
                    }
                    action(Action1000000091)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Register - Quantity';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Register";
                    }
                    action(Action1000000090)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Transaction Detail';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Transaction Detail";
                    }
                    action(Action1000000089)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Back Order Fill by Item';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Back Order Fill by Item";
                    }
                    action(Action1000000088)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Issue History';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Issue History";
                    }
                    action(Action1000000087)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Picking List by Item';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Picking List by Item";
                    }
                    action(Action1000000086)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Purchase Advice';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Purchase Advice";
                    }
                    action(Action1000000085)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Sales Order Status';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Sales Order Status";
                    }
                    action(Action1000000084)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory Purchase Orders';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Purchase Order Status";
                    }
                    action("Inventory - Sales Statistics")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Sales Statistics';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Sales Statistics";
                    }
                    action(Action1000000082)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Customer Sales';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Sales by Customer";
                    }
                    action(Action1000000081)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Vendor Purchases';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Vendor/Item Statistics";
                    }
                    action(Action1000000080)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Reorders';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Inventory - Reorders";
                    }
                    action(Action1000000079)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Sales Back Orders';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Inventory - Sales Back Orders";
                    }
                    action(Action1000000078)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Nonstock Item Sales';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Catalog Item Sales";
                    }
                    action(Action1000000077)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory - Cost Variance';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Inventory - Cost Variance";
                    }
                    action(Action1000000076)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory Valuation';
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Inventory Valuation";
                    }
                    action(Action1000000075)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Invt. Valuation - Cost Spec.';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Invt. Valuation - Cost Spec.";
                    }
                    action(Action1000000074)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory Valuation - WIP';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Inventory Valuation - WIP";
                    }
                    action(Action1000000073)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Register - Value';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Register - Value";
                    }
                    action(Action1000000072)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Charges - Specification';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Charges - Specification";
                    }
                    action(Action1000000071)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Age Composition - Qty.';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Age Composition - Qty.";
                    }
                    action(Action1000000070)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Age Composition - Value';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Age Composition - Value";
                    }
                    action(Action1000000069)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Expiration - Quantity';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Expiration - Quantity";
                    }
                    action(Action1000000068)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Cost Shares Breakdown';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Cost Shares Breakdown";
                    }
                    action(Action1000000067)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Detailed Calculation';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Detailed Calculation";
                    }
                    action(Action1000000066)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Rolled-up Cost Shares';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Rolled-up Cost Shares";
                    }
                    action(Action1000000065)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Single-Level Cost Shares';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Single-level Cost Shares";
                    }
                    action(Action1000000064)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory to G/L Reconcile';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Inventory to G/L Reconcile";
                    }
                    action(Action1000000063)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Inventory Availability';
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Availability Status";
                    }
                    action(Action1000000062)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Availability Projection';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Availability Projection";
                    }
                    action(Action1000000061)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Charges - Specification';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Item Charges - Specification";
                    }
                    action(Action1000000060)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Turnover';
                        Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    // DRS NCUpgrade 03/30/23   RunObject = Report UnknownReport50000;
                    }
                    action("Purchase Line Stats")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Purchase Line Stats';
                        RunObject = Report "Purchase Lines Status";
                    }
                }
                group("Job Manager Reports")
                {
                    Caption = 'Job Manager Reports';
                    Image = PrintReport;

                    action("Job Actual to Budget (Cost)")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Job Actual to Budget (Cost)';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Job Actual to Budget (Cost)";
                    }
                    action("Completed Jobs")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Completed Jobs';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Completed Jobs";
                    }
                    action("Job List")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Job List';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Job List";
                    }
                    action("Job Actual to Budget (Price)")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Job Actual to Budget (Price)';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Job Actual to Budget (Price)";
                    }
                    action("Customer Jobs (Price)")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Customer Jobs (Price)';
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        RunObject = Report "Customer Jobs (Price)";
                    }
                }
            }
        }
        addafter(ApprovalEntries)
        {
            separator(Action1000000048)
            {
            }
            action(PopUpNoteEntry)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Pop-Up Note Entry';
                Image = Note;
            }
        }
        addafter("Item Tracing")
        {
            action("Compliance List")
            {
                ApplicationArea = All;
                RunObject = page "Compliance List";
                RunPageLink = "Item No."=field("No.");
                Image = EditList;
            }
        }
    }
    var "-- JM --": Integer;
    LookupRecT: Record Item;
    JobQtyRemaining: Decimal;
    "Req.LineQty": Decimal;
    ItemLedg: Record "Item Ledger Entry";
    "-- DE --": Integer;
    ItemLedgerEntryT: Record "Item Ledger Entry";
    OK: Boolean;
}
