pageextension 50241 ICPPurchaseLineFactBox extends "Purchase Line FactBox"
{
    layout
    {
        addafter("Availability")
        {
            field(Comment; Item.Comment)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Item Comment';
                Lookup = false;
                ToolTip = 'Comments added';

                trigger OnDrillDown()
                begin
                    ShowDetails();
                end;
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        if Item.Get(Rec."No.")then begin
            item.CalcFields(Comment);
        end;
    end;
    var Item: Record Item;
    local procedure ShowDetails()
    var
        item: Record Item;
        CommentLine: Record "Comment Line";
    begin
        if Rec.Type = Rec.Type::Item then begin
            Item.Get(Rec."No.");
            CommentLine."Table Name":=CommentLine."Table Name"::Item;
            CommentLine.SetRange("Table Name", CommentLine."Table Name");
            CommentLine.SetRange("No.", Item."No.");
            If CommentLine.FindFirst Then PAGE.Run(PAGE::"Comment Sheet", CommentLine, Rec."No.");
        end;
    end;
}
