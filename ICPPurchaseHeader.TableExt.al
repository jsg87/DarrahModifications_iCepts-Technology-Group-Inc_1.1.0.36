TableExtension 50113 ICPPurchaseHeader extends "Purchase Header"
{
    fields
    {
        field(50000; "User Id on Insert"; Code[50])
        {
            Editable = false;
        }
        field(50001; "Receiver Comment"; Text[80])
        {
            Description = 'DE';

            trigger OnValidate()
            var
                PurchCommentLine: Record "Purch. Comment Line";
                PurchCommentLineT: Record "Purch. Comment Line";
                NextCommentLineNo: Integer;
            begin
                //DE
                if "Receiver Comment" <> '' then begin
                    PurchCommentLine.SetRange("Document Type", "Document Type");
                    PurchCommentLine.SetRange("No.", "No.");
                    PurchCommentLine.SetFilter("Document Line No.", '%1', 0);
                    if PurchCommentLine.FindLast()then NextCommentLineNo:=PurchCommentLine."Line No." + 10000
                    else
                        NextCommentLineNo:=10000;
                    PurchCommentLineT.Init();
                    PurchCommentLineT."Document Type":="Document Type";
                    PurchCommentLineT."No.":="No.";
                    PurchCommentLineT."Line No.":=NextCommentLineNo;
                    PurchCommentLineT.Date:=WorkDate;
                    PurchCommentLineT.Comment:="Receiver Comment";
                    //BCUpdate DRS    PurchCommentLineT."Print On Posted Receipt" := true;
                    //PurchCommentLineT."Print On Order" := TRUE;
                    PurchCommentLineT.Insert;
                end;
            //DE
            end;
        }
        field(50003; "Purchase Return Closed"; Boolean)
        {
            Description = 'DE28';
            Editable = false;
        }
        field(50004; "Purch. Ret. Closed-Not Posted"; Boolean)
        {
            Description = 'DE28.1';
            Editable = false;
        }
        field(50005; "Minimum Order Amt."; Decimal)
        {
            CalcFormula = lookup(Vendor."Minimum Order Amt." where("No."=field("Buy-from Vendor No.")));
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key1;"Document Type",Status,"Expected Receipt Date")
    // {
    // }
    }
    procedure CreatePurchaseHeaderCommments(var PurchaseHeader: Record "Purchase Header")
    var
        CommentLine: Record "Comment Line";
        PurchCommentLine: record "Purch. Comment Line";
        TNameEnum: Enum "Comment Line Table Name";
    begin
        //RFM10366 DXD 10.5.23
        CommentLine.RESET;
        CommentLine.SetFilter("Table Name", '%1', TNameEnum::Vendor);
        CommentLine.SetRange("No.", PurchaseHeader."Buy-from Vendor No.");
        CommentLine.SETRANGE(PurchHeaderComment, TRUE);
        if CommentLine.FindSet()then begin
            repeat PurchCommentLine.Init();
                PurchCommentLine."Document Type":=PurchaseHeader."Document Type";
                PurchCommentLine."No.":=PurchaseHeader."No.";
                PurchCommentLine."Line No.":=CommentLine."Line No.";
                PurchCommentLine.Date:=CommentLine.Date;
                PurchCommentLine.Comment:=CommentLine.Comment;
                PurchCommentLine."Print On PO Acknowledgement":=true;
                PurchCommentLine."Print On Purch. Return Order":=true;
                PurchCommentLine.Insert();
            until CommentLine.next = 0;
        end;
    //RFM10366 END
    end;
}
