Codeunit 50004 "ACC Function Library"
{
    trigger OnRun()
    begin
        BatchMyItems;
    end;
    procedure CheckConfidentialDoc(RecordLink: Record "Record Link"; DocName: Text[50])AttachtoPO: Boolean var
        RecRef: RecordRef;
        FldRef: FieldRef;
        CompanyInformation: Record "Company Information";
    begin
        //DE21 This Function Added to enforce Confidential Document Attachment Policy For Outgoing Documents
        RecRef.GetTable(RecordLink);
        case DocName of 'Purchase Order': FldRef:=RecRef.Field(50050);
        'Sales Order': FldRef:=RecRef.Field(50051);
        'Sales Quote': FldRef:=RecRef.Field(50052);
        'Sales Invoice': FldRef:=RecRef.Field(50053);
        'Purchase Quote': FldRef:=RecRef.Field(50054);
        'Purchase Invoice': FldRef:=RecRef.Field(50055);
        end;
        CompanyInformation.Get();
        AttachtoPO:=FldRef.Value;
    /* BCUPgrade DRS   
            if (CompanyInformation."Confidential Attachment Policy" = CompanyInformation."confidential attachment policy"::"Not Allowed") and
              RecordLink."Company Confidential" and AttachtoPO then begin
               Message('Company Policy PROHIBITS attaching this CONFIDENTIAL Document,\\''%1'',\\' +
               'to an OUTGOING %2!!!', RecordLink.URL1, DocName);
               AttachtoPO := false;
           end else
               if ((CompanyInformation."Confidential Attachment Policy" =
                   CompanyInformation."confidential attachment policy"::Ask) and
                  RecordLink."Company Confidential" and AttachtoPO) then begin
                   AttachtoPO := Confirm('Are you SURE you want to allow this CONFIDENTIAL Document,\\' + '''%1'',\\' +
                   'to be attached to an OUTGOING %2?', false, RecordLink.URL1, DocName);
               end; */
    end;
    procedure TransferLink(RecordLink: Record "Record Link"; DocType: Option Quote, "Order", Invoice, "Credit Memo", "Blanket Order", "Return Order"; DocumentNo: Code[20]; TableNo: Integer)
    var
        SalesDoc: Record "Sales Header";
        PurchDoc: Record "Purchase Header";
        newRecLink: Record "Record Link";
        RecRef: RecordRef;
    begin
        if TableNo = 36 then begin
            SalesDoc.Get(DocType, DocumentNo);
            RecRef.GetTable(SalesDoc);
        end
        else if TableNo = 38 then begin
                PurchDoc.Get(DocType, DocumentNo);
                RecRef.GetTable(PurchDoc);
            end;
        newRecLink.Init;
        newRecLink."Link ID":=GetLastLink;
        newRecLink."Record ID":=RecRef.RecordId;
        newRecLink.URL1:=RecordLink.URL1;
        /* BCUpgrade DRS newRecLink.URL2 := RecordLink.URL2;
        newRecLink.URL3 := RecordLink.URL3;
        newRecLink.URL4 := RecordLink.URL4; */
        newRecLink.Description:=RecordLink.Description;
        newRecLink.Type:=RecordLink.Type;
        newRecLink.Note:=RecordLink.Note;
        newRecLink.Created:=RecordLink.Created;
        newRecLink."User ID":=RecordLink."User ID";
        newRecLink.Company:=RecordLink.Company;
        newRecLink.Notify:=RecordLink.Notify;
        newRecLink."To User ID":=RecordLink."To User ID";
        /* BCUpgrade DRS 
         newRecLink."Attach to PI" := RecordLink."Attach to PI";
         newRecLink."Attach to PQ" := RecordLink."Attach to PQ";
         newRecLink."Attach to PO" := RecordLink."Attach to PO";
         newRecLink."Attach to SI" := RecordLink."Attach to SI";
         newRecLink."Attach to SQ" := RecordLink."Attach to SQ";
         newRecLink."Attach to SO" := RecordLink."Attach to SO"; */
        newRecLink.Insert;
    end;
    local procedure GetLastLink(): Integer var
        Rec: Record "Record Link";
    begin
        if Rec.FindLast then exit(Rec."Link ID" + 1)
        else
            exit(1);
    end;
    procedure SplitFilename(Filename: Text; var Path: Text; var Name: Text)
    var
        Pos: Integer;
        Found: Boolean;
    begin
        Path:='';
        Name:='';
        Filename:=DelChr(Filename, '<>');
        if(Filename = '')then exit;
        Pos:=StrLen(Filename);
        repeat Found:=(CopyStr(Filename, Pos, 1) = '\');
            if not Found then Pos:=Pos - 1;
        until(Pos = 0) or Found;
        if Found then begin
            Path:=CopyStr(Filename, 1, Pos);
            Name:=CopyStr(Filename, Pos + 1);
        end
        else
        begin
            Path:='';
            Name:=Filename;
        end;
    end;
    local procedure BatchUpdateUsage()
    var
        Job: Record Job;
        JobPlanningLine: Record "Job Planning Line";
    begin
        Job.SetFilter(Status, '<>%1', Job.Status::Completed);
        if Job.FindSet then begin
            repeat Job."Apply Usage Link":=true;
                Job.Modify;
                JobPlanningLine.SetRange("Job No.", Job."No.");
                JobPlanningLine.SetRange("Schedule Line", true);
                if JobPlanningLine.FindSet then begin
                    repeat JobPlanningLine.Validate("Usage Link", true);
                        if JobPlanningLine."Planning Date" = 0D then JobPlanningLine.Validate("Planning Date", WorkDate);
                        JobPlanningLine.Modify(true);
                    until JobPlanningLine.Next = 0;
                end;
            until Job.Next = 0;
        end;
    end;
    local procedure BatchMyItems()
    var
        myitems: Record "My Item";
        newMyItem: Record "My Item";
    begin
        if myitems.FindSet then begin
            repeat newMyItem.Init;
                newMyItem.TransferFields(myitems);
                newMyItem."User ID":='DARRAH\' + myitems."User ID";
                newMyItem.Insert;
                myitems.Delete;
            until myitems.Next = 0;
        end;
    end;
    procedure SplitCompanyName(UserIn: Code[50]; var UserOut: Code[50])
    var
        Pos: Integer;
        Found: Boolean;
        Placeholder: Code[50];
    begin
        Placeholder:='';
        UserOut:='';
        UserIn:=DelChr(UserIn, '<>');
        if(UserIn = '')then exit;
        Pos:=StrLen(UserIn);
        repeat Found:=(CopyStr(UserIn, Pos, 1) = '\');
            if not Found then Pos:=Pos - 1;
        until(Pos = 0) or Found;
        if Found then begin
            Placeholder:=CopyStr(UserIn, 1, Pos);
            UserOut:=CopyStr(UserIn, Pos + 1);
        end
        else
        begin
            Placeholder:='';
            UserOut:=UserIn;
        end;
    end;
    procedure CustomerCheckPastDue(CustNo: Code[20])IsPastDue: Boolean var
        lvCustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        IsPastDue:=false;
        lvCustLedgerEntry.SetRange("Customer No.", CustNo);
        lvCustLedgerEntry.SetRange(Open, true);
        if lvCustLedgerEntry.FindSet then begin
            repeat lvCustLedgerEntry.CalcFields("Remaining Amount");
                if lvCustLedgerEntry."Remaining Amount" > 0 then begin
                    if lvCustLedgerEntry."Due Date" < WorkDate then IsPastDue:=true;
                end;
            until lvCustLedgerEntry.Next = 0;
        end;
    end;
}
