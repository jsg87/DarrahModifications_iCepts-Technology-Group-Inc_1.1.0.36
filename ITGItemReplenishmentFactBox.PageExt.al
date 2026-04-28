pageextension 50224 ITGItemReplenishmentFactBox extends "Item Replenishment FactBox"
{
    layout
    {
        addafter("Replenishment System")
        {
            field("Comments"; Rec.Comment)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Comments';
                ToolTip = 'Allows for Display of Existing Comments from the Item Comment Sheet';

                trigger OnDrillDown()
                var
                    CommentLine: Record "Comment Line";
                begin
                    if Rec.Comment = true then begin
                        CommentLine.SetRange("No.", Rec."No.");
                        PAGE.Run(PAGE::"Comment Sheet", CommentLine);
                    end
                    else
                        Message('No Comments Exist for Item  %1', Rec."No.");
                end;
            }
        }
    }
}
