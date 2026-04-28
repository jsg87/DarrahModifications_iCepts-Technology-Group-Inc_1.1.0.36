codeunit 50404 ICPUploadRecordLinks
{
    trigger OnRun()
    begin
        MainProcess()end;
    procedure MainProcess(): Boolean var
        Handled: Boolean;
        RecordLinksUploaded: Boolean;
    begin
        RecordLinksUploaded:=DoUploadRecordLinks(Handled);
        exit(RecordLinksUploaded)end;
    local procedure DoUploadRecordLinks(pHandled: Boolean): Boolean var
        iInStream: InStream;
        iUploadResult: Boolean;
        iDialogCaption: Text;
        iFileName: Text;
        iLineText: Text;
        iFieldsList: List of[Text];
        iCleanFieldsList: List of[Text];
        iSeparatersList: List of[Text];
        Tab: char;
        iField: text;
        iLastLinkID: Integer;
        Item: Record "Item";
        RecordLink: Record "Record Link";
        iFieldCounter: Integer;
        RecordLinkMgt: Codeunit "Record Link Management";
        iRecordLinksUploaded: Boolean;
        iRecordRef: RecordRef;
        iGotRecordID: Boolean;
        iGotLinkType: Boolean;
        Dialog: Dialog;
        RecordRef: RecordRef;
        Convert: Codeunit "Base64 Convert";
    begin
        if pHandled then exit(true);
        iRecordLinksUploaded:=false;
        Tab:=9;
        iSeparatersList.Add(FORMAT(Tab, 0, '<CHAR>'));
        iUploadResult:=UploadIntoStream(iDialogCaption, '', '', iFileName, iInStream);
        if not iUploadResult then exit(false);
        if Confirm('Do you want to delete all existing record links?', false)then DeleteAllRecordLinks();
        RecordLink.Reset();
        If RecordLink.FindLast()then iLastLinkID:=RecordLink."Link ID"
        else
            iLastLinkID:=0;
        Dialog.Open('Creating Record Links: #1########');
        if iUploadResult then repeat iInStream.ReadText(iLineText);
                iFieldsList:=iLineText.Split(iSeparatersList);
                If iFieldsList.Count = 8 then begin
                    iLastLinkID+=1;
                    iFieldCounter:=0;
                    iGotRecordID:=false;
                    Dialog.Update(1, iLastLinkID);
                    RecordLink.Init();
                    RecordLink."Link ID":=iLastLinkID;
                    RecordLink.Company:=CompanyName;
                    RecordLink.Created:=CurrentDateTime;
                    RecordLink."User ID":=UserId;
                    foreach iField in iFieldsList do begin
                        iField:=iField.Replace('"', '');
                        iFieldCounter+=1;
                        case iFieldCounter of 2: begin
                            if iField <> '' then begin
                                iGotRecordID:=Evaluate(RecordLink."Record ID", iField);
                                If iGotRecordID then begin
                                    RecordRef:=RecordLink."Record ID".GetRecord();
                                    iGotRecordID:=not RecordRef.IsEmpty();
                                end;
                            end end;
                        3: begin
                            iField:=iField.Replace('I:', 'https://darrahelectriccompany.sharepoint.com/sites/BusinessCentral/Shared%20Documents');
                            Evaluate(RecordLink.URL1, iField);
                        end;
                        4: iGotLinkType:=Evaluate(RecordLink.Type, iField);
                        5: If RecordLink.Type = RecordLink.Type::Note then begin
                                RecordLinkMgt.WriteNote(RecordLink, Convert.FromBase64(iField, TextEncoding::Windows));
                            end;
                        6: Evaluate(RecordLink.Description, CopyStr(iField, 1, 250));
                        7: Evaluate(RecordLink.Created, iField);
                        8: Evaluate(RecordLink."User ID", iField);
                        end;
                    end;
                    If iGotRecordID and iGotLinkType then RecordLink.Insert();
                end;
            until(iInStream.EOS);
        iRecordLinksUploaded:=true;
        exit(iRecordLinksUploaded);
    end;
    local procedure DeleteAllRecordLinks()
    var
        RecordLink: Record "Record Link";
        Dialog: Dialog;
        Counter: Integer;
    begin
        //  RecordLink.SetFilter(Type, '%1|%2', RecordLink.Type::Link, RecordLink.Type::Note);
        Dialog.Open('Deleting Record Links: #1######## of #2########');
        Dialog.Update(2, RecordLink.Count());
        if RecordLink.FindSet()then repeat RecordLink.Delete();
                Counter+=1;
                Dialog.Update(1, Counter);
            until RecordLink.Next() = 0;
        Commit();
        Dialog.Close();
    end;
}
