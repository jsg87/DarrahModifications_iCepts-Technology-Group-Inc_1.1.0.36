PageExtension 50207 ICPSalesReturnOrder extends "Sales Return Order"
{
    layout
    {
        modify("Ship-to Name")
        {
            Visible = false;
        }
        modify("Ship-to Address")
        {
            Visible = false;
        }
        modify("Ship-to Address 2")
        {
            Visible = false;
        }
        modify("Ship-to City")
        {
            Visible = false;
        }
        modify("Ship-to County")
        {
            Visible = false;
        }
        modify("Ship-to Post Code")
        {
            Visible = false;
        }
        modify("Ship-to Contact")
        {
            Visible = false;
        }
        addafter("Ship-to")
        {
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
        }
    }
    actions
    {
        addafter(Reopen)
        {
            action("<Action1240070000>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Close Sales &Return';

                trigger OnAction()
                var
                    ReleaseSalesDoc: Codeunit "ICPReleaseSalesDocument";
                begin
                    //START DE24.1
                    ReleaseSalesDoc.CloseSalesReturn(Rec);
                    CurrPage.Update;
                //FINISH DE24.1
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        myInt: Integer;
    begin
        //DE31 START
        IF Rec."Sales Return Closed" THEN CurrPage.EDITABLE(FALSE)
        ELSE
            CurrPage.EDITABLE(TRUE);
    //DE31 FINISH
    end;
}
