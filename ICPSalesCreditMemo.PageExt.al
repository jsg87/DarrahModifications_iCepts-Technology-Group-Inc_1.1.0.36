PageExtension 50114 ICPSalesCreditMemo extends "Sales Credit Memo"
{
    layout
    {
        //Unsupported feature: Property Modification (Name) on ""Foreign Trade"(Control 1907468901)".
        addafter(General)
        {
            group(Shipping)
            {
                Caption = 'Shipping';

                field("Orig. Ship-to Code"; Rec."Orig. Ship-to Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Orig. Ship-to Name"; Rec."Orig. Ship-to Name")
                {
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Orig. Ship-to Address"; Rec."Orig. Ship-to Address")
                {
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Orig. Ship-to Address 2"; Rec."Orig. Ship-to Address 2")
                {
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Orig. Ship-to City"; Rec."Orig. Ship-to City")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Orig. Ship-to County"; Rec."Orig. Ship-to County")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Ship-to State / ZIP Code';
                }
                field("Orig. Ship-to Post Code"; Rec."Orig. Ship-to Post Code")
                {
                    ApplicationArea = Basic, Suite;
                    Importance = Promoted;
                }
                field("Orig. Ship-to Contact"; Rec."Orig. Ship-to Contact")
                {
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Ship-to UPS Zone"; Rec."Ship-to UPS Zone")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
        moveafter("Applies-to ID"; "Location Code")
        moveafter("Location Code"; "Shipment Date")
    }
    var
}
