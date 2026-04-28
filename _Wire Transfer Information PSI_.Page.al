page 50049 "Wire Transfer Information PSI"
{
    /*
    iCepts WRW 10/28/24 - RFM10498 Proforma Sales Invoice
    */
    ApplicationArea = Basic, Suite;
    Caption = 'Wire Transfer Information - PSI';
    PageType = Card;
    SourceTable = "ITGWireTransferInformationPSI";
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Bank Name Description"; Rec."Bank Name Description")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Bank Address Description"; Rec."Bank Address Description")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Swift Code"; Rec."Swift Code")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("ABA / Routing No."; Rec."ABA / Routing No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get()then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
