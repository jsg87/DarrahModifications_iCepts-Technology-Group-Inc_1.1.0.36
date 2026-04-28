PageExtension 50203 ICPItemCard extends "Item Card"
{
    layout
    {
        modify("No.")
        {
            Caption = '*No.';
        }
        modify(Description)
        {
            Caption = '*Description';
        }
        modify("Description 2") //show Description 2 on page dxd 10.06.23
        {
            Visible = true;
            Enabled = true;
        }
        modify("Base Unit of Measure")
        {
            Caption = '*Base Unit of Measure';
        }
        //Unsupported feature: Property Insertion (Visible) on "GTIN(Control 135)".
        modify("Item Category Code")
        {
            Caption = '*Item Category Code';
        }
        modify("Inventory Value Zero")
        {
            Visible = true;
        }
        //Unsupported feature: Property Modification (Name) on ""Gross Weight"(Control 235)".
        //Unsupported feature: Property Insertion (Visible) on ""Standard Cost"(Control 28)".
        //Unsupported feature: Property Modification (Level) on ""Unit Cost"(Control 30)".
        //Unsupported feature: Property Insertion (Visible) on "ForeignTrade(Control 177)".
        //Unsupported feature: Property Modification (SourceExpr) on ""Vendor Item No."(Control 52)".
        //Unsupported feature: Property Modification (Name) on ""Vendor Item No."(Control 52)".
        //Unsupported feature: Property Insertion (Visible) on "Control230(Control 230)".
        //Unsupported feature: Property Insertion (Visible) on "Control1907509201(Control 1907509201)".
        /* Cathi wants to show for setup 06.16.23 dxd start
        modify("Gen. Prod. Posting Group")
        {
            Visible = false;
        }*/
        //06.16.23 dxd end
        addafter(Description)
        {
            /* Will be on new BC Version //07.25.23
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = Basic, Suite;
            }*/
            //07.25.23
            field("Eng. Description"; Rec."Eng. Description")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Ext. Text Exists"; Rec."Ext. Text Exists")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Item Category Code")
        {
            field("Router Type"; Rec."Router Type")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Created From Nonstock Item")
        {
            field(Control1000000106; Rec.Comment)
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter(Blocked)
        {
            field("User Id on Insert"; Rec."User Id on Insert")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Last Date Modified")
        {
            field("Engineering Approved"; Rec."Engineering Approved")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Test Required"; Rec."Test Required")
            {
                ApplicationArea = Basic, Suite;
            }
        /*  //Do Not Show 06.20.23
            field("Nameplate Selection"; Rec."Nameplate Selection")
            {
                ApplicationArea = Basic, Suite;
            }
            */
        }
        /*  DRS BCUpgrade 3/30/23   addfirst(Purchase)
            {
                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Manufacturer Name"; Rec."Manufacturer Name")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            addafter("Stockkeeping Unit Exists")
            {
                field("StockKeeping Units"; Rec."StockKeeping Units")
                {
                    ApplicationArea = Basic, Suite;
                }
            } */
        addafter(Critical)
        {
            field("Requisition Category"; Rec."Requisition Category")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addfirst(FactBoxes)
        {
            part(Control1000000116; "Compliance Factbox")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Compliance';
                SubPageLink = "Item No."=field("No.");
                SubPageView = sorting("Item No.");
            }
            part(Supply; ICPItemSupplyFactbox)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Supply';
                SubPageLink = "No."=field("No.");
                SubPageView = sorting("No.");
            }
            part(Demand; ICPItemDemandFactbox)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Demand';
                SubPageLink = "No."=field("No.");
                SubPageView = sorting("No.");
            }
        }
        moveafter(Description; "Description 2") //10.06.23
        moveafter("Eng. Description"; "Base Unit of Measure")
        moveafter("Base Unit of Measure"; "Item Category Code")
        moveafter("Item Category Code"; "Unit Cost")
        moveafter("Unit Cost"; "Shelf No.")
        movebefore(Blocked; "Automatic Ext. Texts")
        moveafter("Automatic Ext. Texts"; "Created From Nonstock Item")
        moveafter("Created From Nonstock Item"; "Inventory Value Zero") //06.20.23
    }
    actions
    {
        //Unsupported feature: Property Modification (Level) on ""Requisition Worksheet"(Action 1905370404)".
        //Unsupported feature: Property Modification (Level) on ""Item Journal"(Action 1904344904)".
        //Unsupported feature: Property Modification (Level) on ""Item Reclassification Journal"(Action 1906716204)".
        //Unsupported feature: Property Modification (Level) on ""Item Tracing"(Action 1902532604)".
        //Unsupported feature: Property Insertion (Visible) on "Action300(Action 300)".
        addafter(Identifiers)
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
        addafter("&Create Stockkeeping Unit")
        {
            action("FP Create Stockkeeping Unit")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'FP Create Stockkeeping Unit';
                Image = CreateSKU;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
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
    var LookupRecT: Record Item;
    JobQtyRemaining: Decimal;
    "Req.LineQty": Decimal;
    ItemLedg: Record "Item Ledger Entry";
    "-- acc": Integer;
    i: Integer;
}
