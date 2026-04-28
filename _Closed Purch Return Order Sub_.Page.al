Page 50030 "Closed Purch Return Order Sub"
{
    // DE11 -- Sam, Sept. 13, 2011
    //   Added Disposition field to page following description
    // //POPN  Add Global variable
    //         Add one Local functions
    // //POPN5.02  Added code to InsertExtText function
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    Editable = false;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Purchase Line";
    SourceTableView = where("Document Type"=filter("Return Order"));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    begin
                        Rec.ShowShortcutDimCode(ShortcutDimCode);
                    end;
                }
                field("Item Reference No."; Rec."Item Reference No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("IC Partner Ref. Type"; Rec."IC Partner Ref. Type")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("IC Partner Reference"; Rec."IC Partner Reference")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Nonstock; Rec.Nonstock)
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Disposition; Rec.Disposition)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Return Reason Code"; Rec."Return Reason Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    Visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Tax Liable"; Rec."Tax Liable")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    Visible = false;
                }
                field("Tax Area Code"; Rec."Tax Area Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Provincial Tax Area Code"; Rec."Provincial Tax Area Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Tax Group Code"; Rec."Tax Group Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Use Tax"; Rec."Use Tax")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Inv. Discount Amount"; Rec."Inv. Discount Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Return Qty. to Ship"; Rec."Return Qty. to Ship")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Return Qty. Shipped"; Rec."Return Qty. Shipped")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Qty. to Invoice"; Rec."Qty. to Invoice")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                }
                field("Allow Item Charge Assignment"; Rec."Allow Item Charge Assignment")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Qty. to Assign"; Rec."Qty. to Assign")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        CurrPage.SaveRecord;
                        Rec.ShowItemChargeAssgnt;
                        CurrPage.Update(false);
                    end;
                }
                field("Qty. Assigned"; Rec."Qty. Assigned")
                {
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        CurrPage.SaveRecord;
                        Rec.ShowItemChargeAssgnt;
                        CurrPage.Update(false);
                    end;
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Insurance No."; Rec."Insurance No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Budgeted FA No."; Rec."Budgeted FA No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("FA Posting Type"; Rec."FA Posting Type")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Depr. until FA Posting Date"; Rec."Depr. until FA Posting Date")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Depreciation Book Code"; Rec."Depreciation Book Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Depr. Acquisition Cost"; Rec."Depr. Acquisition Cost")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Blanket Order Line No."; Rec."Blanket Order Line No.")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Appl.-to Item Entry"; Rec."Appl.-to Item Entry")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
            /* BCUpgrade DRS
                  field("ShortcutDimCode[3]"; rec.d ShortcutDimCode[3])
                  {
                      ApplicationArea = Basic,Suite;
                      CaptionClass = '1,2,3';
                      Visible = false;

                      trigger OnLookup(var Text: Text): Boolean
                      begin
                          Rec.LookupShortcutDimCode(3, Rec.ShortcutDimCode[3]);
                      end;

                      trigger OnValidate()
                      begin
                          Rec.ValidateShortcutDimCode(3, ShortcutDimCode[3]);
                      end;
                  }
                  field("ShortcutDimCode[4]"; ShortcutDimCode[4])
                  {
                      ApplicationArea = Basic,Suite;
                      CaptionClass = '1,2,4';
                      Visible = false;

                      trigger OnLookup(var Text: Text): Boolean
                      begin
                          Rec.LookupShortcutDimCode(4, ShortcutDimCode[4]);
                      end;

                      trigger OnValidate()
                      begin
                          Rec.ValidateShortcutDimCode(4, ShortcutDimCode[4]);
                      end;
                  }
                  field("ShortcutDimCode[5]"; ShortcutDimCode[5])
                  {
                      ApplicationArea = Basic,Suite;
                      CaptionClass = '1,2,5';
                      Visible = false;

                      trigger OnLookup(var Text: Text): Boolean
                      begin
                          Rec.LookupShortcutDimCode(5, ShortcutDimCode[5]);
                      end;

                      trigger OnValidate()
                      begin
                          Rec.ValidateShortcutDimCode(5, ShortcutDimCode[5]);
                      end;
                  }
                  field("ShortcutDimCode[6]"; ShortcutDimCode[6])
                  {
                      ApplicationArea = Basic,Suite;
                      CaptionClass = '1,2,6';
                      Visible = false;

                      trigger OnLookup(var Text: Text): Boolean
                      begin
                          Rec.LookupShortcutDimCode(6, ShortcutDimCode[6]);
                      end;

                      trigger OnValidate()
                      begin
                          Rec.ValidateShortcutDimCode(6, ShortcutDimCode[6]);
                      end;
                  }
                  field("ShortcutDimCode[7]"; ShortcutDimCode[7])
                  {
                      ApplicationArea = Basic,Suite;
                      CaptionClass = '1,2,7';
                      Visible = false;

                      trigger OnLookup(var Text: Text): Boolean
                      begin
                          Rec.LookupShortcutDimCode(7, ShortcutDimCode[7]);
                      end;

                      trigger OnValidate()
                      begin
                          Rec.ValidateShortcutDimCode(7, ShortcutDimCode[7]);
                      end;
                  }
                  field("ShortcutDimCode[8]"; ShortcutDimCode[8])
                  {
                      ApplicationArea = Basic,Suite;
                      CaptionClass = '1,2,8';
                      Visible = false;

                      trigger OnLookup(var Text: Text): Boolean
                      begin
                          Rec.LookupShortcutDimCode(8, ShortcutDimCode[8]);
                      end;

                      trigger OnValidate()
                      begin
                          Rec.ValidateShortcutDimCode(8, ShortcutDimCode[8]);
                      end;
                  } */
            }
        }
    }
    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';

                action("E&xplode BOM")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'E&xplode BOM';
                    Image = ExplodeBOM;

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        ExplodeBOM;
                    end;
                }
                action("&Reserve")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Reserve';

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        ShowReservation;
                    end;
                }
                action("Order &Tracking")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Order &Tracking';

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        ShowTracking;
                    end;
                }
            }
            group("&Line")
            {
                Caption = '&Line';

                group("Item Availability by")
                {
                    Caption = 'Item Availability by';

                    action(Period)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Period';

                        trigger OnAction()
                        begin
                            //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                            /*CurrPage.PurchLines.PAGE.*/
                            _ItemAvailability(0);
                        end;
                    }
                    action(Variant)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Variant';

                        trigger OnAction()
                        begin
                            //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                            /*CurrPage.PurchLines.PAGE.*/
                            _ItemAvailability(1);
                        end;
                    }
                    action(Location)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Location';

                        trigger OnAction()
                        begin
                            //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                            /*CurrPage.PurchLines.PAGE.*/
                            _ItemAvailability(2);
                        end;
                    }
                }
                action(Dimensions)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        _ShowDimensions;
                    end;
                }
                action("Co&mments")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Co&mments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        _ShowLineComments;
                    end;
                }
                action("Item Charge &Assignment")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Item Charge &Assignment';

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        ItemChargeAssgnt;
                    end;
                }
                action("Item &Tracking Lines")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    ShortCutKey = 'Shift+Ctrl+I';

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #6640. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchLines.PAGE.*/
                        _OpenItemTrackingLines;
                    end;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(ShortcutDimCode);
    end;
    trigger OnDeleteRecord(): Boolean var
        ReservePurchLine: Codeunit "Purch. Line-Reserve";
    begin
        if(Rec.Quantity <> 0) and Rec.ItemExists(Rec."No.")then begin
            Commit;
            if not ReservePurchLine.DeleteLineConfirm(Rec)then exit(false);
            ReservePurchLine.DeleteLine(Rec);
        end;
    end;
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Type:=xRec.Type;
        Clear(ShortcutDimCode);
    end;
    procedure ApproveCalcInvDisc()
    begin
        Codeunit.Run(Codeunit::"Purch.-Disc. (Yes/No)", Rec);
    end;
    procedure CalcInvDisc()
    begin
        Codeunit.Run(Codeunit::"Purch.-Calc.Discount", Rec);
    end;
    procedure ExplodeBOM()
    begin
        Codeunit.Run(Codeunit::"Purch.-Explode BOM", Rec);
    end;
    procedure _ItemAvailability(AvailabilityType: Option Date, Variant, Location, Bin)
    begin
    //BCUpgrade DRS Rec.ItemAvailability(AvailabilityType);
    end;
    procedure ItemAvailability(AvailabilityType: Option Date, Variant, Location, Bin)
    begin
    //BCUpgrade DRS   Rec.ItemAvailability(AvailabilityType);
    end;
    procedure _ShowReservation()
    begin
        Rec.Find();
        Rec.ShowReservation;
    end;
    procedure ShowReservation()
    begin
        Rec.Find();
        Rec.ShowReservation;
    end;
    procedure _ShowDimensions()
    begin
        Rec.ShowDimensions;
    end;
    procedure ShowDimensions()
    begin
        Rec.ShowDimensions;
    end;
    procedure ShowTracking()
    var
        TrackingForm: Page "Order Tracking";
    begin
        TrackingForm.SetPurchLine(Rec);
        TrackingForm.RunModal;
    end;
    procedure ItemChargeAssgnt()
    begin
        Rec.ShowItemChargeAssgnt;
    end;
    procedure _OpenItemTrackingLines()
    begin
        Rec.OpenItemTrackingLines;
    end;
    procedure OpenItemTrackingLines()
    begin
        Rec.OpenItemTrackingLines;
    end;
    procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.Update(SetSaveRecord);
    end;
    procedure _ShowLineComments()
    begin
        Rec.ShowLineComments;
    end;
    procedure ShowLineComments()
    begin
        Rec.ShowLineComments;
    end;
    var ShortcutDimCode: array[8]of Code[20];
}
