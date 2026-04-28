Page 50045 "Record Link Documents List"
{
    PageType = List;
    SourceTable = "Record Link";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Link ID"; Rec."Link ID")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(URL1; Rec.URL1)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                }
                /* BCUpgrade DRS
                 field("Attach to PO"; Rec."Attach to PO")
                 {
                     ApplicationArea = Basic,Suite;
                 }
                 field("Attach to SO"; Rec."Attach to SO")
                 {
                     ApplicationArea = Basic,Suite;
                 }
                 field("Attach to SQ"; Rec."Attach to SQ")
                 {
                     ApplicationArea = Basic,Suite;
                 }
                 field("Attach to SI"; Rec."Attach to SI")
                 {
                     ApplicationArea = Basic,Suite;
                 } 
                field("Attach to PQ"; Rec."Attach to PQ")
                {
                    ApplicationArea = Basic,Suite;
                } */
                field(Note; Rec.Note)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Created; Rec.Created)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Company; Rec.Company)
                {
                    ApplicationArea = Basic, Suite;
                }
                field(Notify; Rec.Notify)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("To User ID"; Rec."To User ID")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean begin
        Evaluate(Rec."Record ID", Rec.GetFilter("Record ID"));
    end;
    var RecordIdOf: RecordID;
    local procedure SetRecRef(recid: RecordID)
    begin
        RecordIdOf:=recid;
    end;
}
