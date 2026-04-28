Page 50043 "Compliance Factbox"
{
    PageType = ListPart;
    SourceTable = Compliance;

    layout
    {
        area(content)
        {
            repeater(Control1000000001)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Documentation Accepted"; Rec."Documentation Accepted")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Date Received"; Rec."Date Received")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
    actions
    {
    }
}
