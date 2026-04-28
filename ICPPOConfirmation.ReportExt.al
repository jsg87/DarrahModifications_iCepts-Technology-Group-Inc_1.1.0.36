reportextension 50005 ICPPOConfirmation extends "Purchase Order"
{
    dataset
    {
        add("Purchase Header")
        {
            Column(CompanyInfoPicture; CompanyInfo.Picture)
            {
            }
            column(ISOTag; CompanyInfo."Footer Picture")
            {
            }
            Column(POComment1; PurchasePayableSetup."Purch Order Comment 1")
            {
            }
            Column(POComment2; PurchasePayableSetup."Purch Order Comment 2")
            {
            }
            Column(POComment3; PurchasePayableSetup."Purch Order Comment 3")
            {
            }
            Column(POComment4; PurchasePayableSetup."Purch Order Comment 4")
            {
            }
            Column(POComment5; PurchasePayableSetup."Purch Order Comment 5")
            {
            }
            Column(POComment6; PurchasePayableSetup."Purch Order Comment 6")
            {
            }
            Column(POComment7; PurchasePayableSetup."Purch Order Comment 7")
            {
            }
            Column(POComment8; PurchasePayableSetup."Purch Order Comment 8")
            {
            }
            Column(POComment9; PurchasePayableSetup."Purch Order Comment 9")
            {
            }
            Column(POComment10; PurchasePayableSetup."Purch Order Comment 10")
            {
            }
            Column(POComment11; PurchasePayableSetup."Purch Order Comment 11")
            {
            }
            Column(POComment12; PurchasePayableSetup."Purch Order Comment 12")
            {
            }
            Column(POComment13; PurchasePayableSetup."Purch Order Comment 13")
            {
            }
            Column(POComment14; PurchasePayableSetup."Purch Order Comment 14")
            {
            }
            Column(POComment15; PurchasePayableSetup."Purch Order Comment 15")
            {
            }
            column(UserName; UserNameT)
            {
            }
        }
        add("Purchase Line")
        {
            column(ReqDocDate; "Purchase Line"."Expected Receipt Date")
            {
            }
            column(Document_No_; "Document No.")
            {
            }
            column(Line_No_; "Line No.")
            {
            }
            column(POHdrTxt1; POHdrCommentTxt[1])
            {
            }
            column(POHdrTxt2; POHdrCommentTxt[2])
            {
            }
            column(POHdrTxt3; POHdrCommentTxt[3])
            {
            }
            column(POHdrTxt4; POHdrCommentTxt[4])
            {
            }
            column(POHdrTxt5; POHdrCommentTxt[5])
            {
            }
            column(POHdrTxt6; POHdrCommentTxt[6])
            {
            }
            column(POHdrTxt7; POHdrCommentTxt[7])
            {
            }
            column(POHdrTxt8; POHdrCommentTxt[8])
            {
            }
            column(POHdrTxt9; POHdrCommentTxt[9])
            {
            }
            column(POHdrTxt10; POHdrCommentTxt[10])
            {
            }
            column(POHdrTxt11; POHdrCommentTxt[11])
            {
            }
            column(POHdrTxt12; POHdrCommentTxt[12])
            {
            }
            column(POHdrTxt13; POHdrCommentTxt[13])
            {
            }
            column(POHdrTxt14; POHdrCommentTxt[14])
            {
            }
            column(POHdrTxt15; POHdrCommentTxt[15])
            {
            }
            column(POHdrTxt16; POHdrCommentTxt[16])
            {
            }
            column(Currency_Code; PRCurrencyCode)
            {
            }
            column(Requested_Shipment_Date; "Requested Shipment Date")
            {
            }
        }
        modify("Purchase Header")
        {
        trigger OnBeforePreDataItem()
        begin
            CompanyInfo.get;
            CompanyInfo.CalcFields(Picture);
            CompanyInfo.CalcFields("Footer Picture");
            PurchasePayableSetup.get;
            GlSetup.get;
        end;
        trigger OnAfterPreDataItem()
        begin
            POHeaderText1:='';
            POHeaderText2:='';
            POHdrCommentText:='';
            Clear(POHdrCommentTxt);
            TextLn:=0;
        end;
        trigger OnAfterAfterGetRecord()
        var
            MyInt: Integer;
            PurchCommentLineHdr: Record "Purch. Comment Line";
        begin
            UserName:="Purchase Header"."Assigned User ID";
            UserNameT:='';
            NameSt:='H\';
            Namesub:="Purchase Header"."User Id on Insert"; //UserName;
            NamePosT:=StrPos(NameSub, 'H\'); //NameSt
            If NamePosT <> 0 then UserNameT:=CopyStr(NameSub, NamePosT + 2)
            else
                UserNameT:=NameSub;
            PurchCommentLineHdr.RESET;
            PurchCommentLineHdr.SetCurrentKey("Document Type", "No.", "Document Line No.", "Line No.");
            PurchCommentLineHdr.Setrange("Document Type", "Purchase Header"."Document Type");
            PurchCommentLineHdr.SETRANGE("No.", "Purchase Header"."No.");
            PurchCommentLineHdr.Setrange("Document Line No.", 0);
            PurchCommentLineHdr.SetRange("Print On PO Acknowledgement", TRUE);
            if PurchCommentLineHdr.FindSet()then begin
                repeat TextLn+=1;
                    POHdrCommentTxt[TextLn]:=PurchCommentLineHdr.Comment;
                until(PurchCommentLineHdr.next = 0) or (TextLn = 16);
            /*
                        POHdrCommentText := PurchCommentLineHdr.Comment;
                        if TextLn = 0 then
                            TextLn := 1;
                        while POHdrCommentText <> '' DO begin

                            if ((POHeaderText2 = '') and
                               (StrLen(POHeaderText1) + strlen(POHdrCommentText) + 1 <= 250)) then begin
                                //if POHdrCommentText <> '' then begin
                                if POHeaderText1 = '' then
                                    POHeaderText1 := POHdrCommentText
                                else
                                    POHeaderText1 := POHeaderText1 + ' ' + POHdrCommentText;
                                POHdrCommentText := '';
                            end else

                                if (strlen(POHeaderText2) + strlen(POHdrCommentText) + 1) <= 250 then begin
                                    if POHeaderText2 = '' then
                                        POHeaderText2 := POHdrCommentText
                                    else
                                        POHeaderText2 := POHeaderText2 + ' ' + POHdrCommentText;
                                    POHdrCommentText := '';
                                end;
                        end;  //endWhile

                    until PurchCommentLineHdr.next = 0;
                    */
            end;
            if "Purchase Header"."Currency Code" = '' then PRCurrencyCode:=GlSetup."LCY Code"
            else
                PRCurrencyCode:="Purchase Header"."Currency Code";
        end;
        }
        // RFM10366 Print Comment 10.10.23 dxd
        addlast("Purchase line")
        {
            dataitem("Purch. Comment Line"; "Purch. Comment Line")
            {
                DataItemLink = "No."=FIELD("Document No."), "Document Line No."=FIELD("Line No.");
                DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")WHERE("Document Type"=CONST(Order), "Print On PO Acknowledgement"=CONST(true));

                column(PrintComment; Comment)
                {
                }
                column(CommentPONo_; "No.")
                {
                }
                column(CommentDoc_Line_No_; "Document Line No.")
                {
                }
                column(CommentLineNo; "Line No.")
                {
                }
            }
        }
    }
    var CompanyInfo: Record "Company Information";
    PurchasePayableSetup: Record "Purchases & Payables Setup";
    GlSetup: Record "General Ledger Setup";
    UserInfo: Record User;
    UserName: Code[50];
    UserNameT: Text[50];
    NamePosT: Integer;
    NameSt: Text[4];
    NameSub: Text[50];
    TempPurchaseLine: Record "Purchase Line" temporary; //10.10.23 dxd comment
    NumberOfLines1: Integer;
    OnLineNumber1: Integer;
    HighestLineNo: Integer;
    POHeaderText1: text[250];
    POHeaderText2: text[250];
    POHdrCommentText: text;
    TextLn: Integer;
    POHdrCommentTxt: Array[16]of text[100];
    PRCurrencyCode: Code[10];
}
