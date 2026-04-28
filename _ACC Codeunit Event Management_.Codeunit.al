Codeunit 50007 "ACC Codeunit Event Management"
{
    trigger OnRun()
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document-Mailing", 'OnBeforeSendEmail', '', false, false)]
    local procedure OnBeforeSendEmailAddAttachments(var TempEmailItem: Record "Email Item" temporary; IsFromPostedDoc: Boolean; PostedDocNo: Code[20]; HideDialog: Boolean; ReportUsage: Integer)
    begin
        AddTheAttachment(TempEmailItem, PostedDocNo);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure OnBeforeSalesPost(var SalesHeader: Record "Sales Header")
    var
        lvCustomer: Record Customer;
        acc: Codeunit "ACC Function Library";
    begin
        if not SalesHeader.Overridden then begin
            if(SalesHeader."Payment Method Code" = 'CC') and not lvCustomer."Credit Override" then Error('This customer is currently blocked because the payment method is credit card.');
            if lvCustomer.Get(SalesHeader."Sell-to Customer No.")then begin
                if(lvCustomer."Payment Terms Code" = 'CIA') and not lvCustomer."Credit Override" then Error('This customer is currently blocked because of Cash In Advance.');
                //a)If the customer has a pastdue balance as of the current date,
                //look at the new Credit Blocked Boolean, If unchecked then check
                if acc.CustomerCheckPastDue(lvCustomer."No.")then begin
                    lvCustomer."Credit Block":=true;
                    lvCustomer.Modify;
                end
                else
                begin
                    // b) If the customer does not have a pastdue balance,
                    // Look at the Customer total balance and if Customer Total Balance > Credit Limit
                    // Look at the new Credit Blocked Boolean, if unchecked then check
                    // (Comment: Don’t worry about whether the current shipment would send them
                    // Over the limit- only concerning if they are currently over their limit)
                    lvCustomer.CalcFields("Balance (LCY)");
                    if lvCustomer."Balance (LCY)" > lvCustomer."Credit Limit (LCY)" then begin
                        lvCustomer."Credit Block":=true;
                        lvCustomer.Modify;
                    end
                    else
                    begin
                        lvCustomer."Credit Block":=false;
                        lvCustomer."Credit Override":=false;
                        lvCustomer.Modify;
                    end;
                end;
                // c)If the Credit Blocked Boolean is checked then look at the Override Boolean
                // If the Override is checked allow the shipment and remove the check in the override Boolean.
                // If neither Boolean is Checked allow the shipment
                if lvCustomer."Credit Block" and not lvCustomer."Credit Override" then Error('This customer has a past due or is over the credit limit.');
                if lvCustomer."Credit Override" and lvCustomer."Credit Block" then begin
                    // At this point allow posting of invoice as well
                    SalesHeader.Overridden:=true;
                    if SalesHeader.Modify then;
                end;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterSalesPost(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean; var CustLedgerEntry: Record "Cust. Ledger Entry"; WhseShip: Boolean; WhseReceiv: Boolean; PreviewMode: Boolean)
    var
        lvCustomer: Record Customer;
    begin
        // If the Override is checked allow the shipment and remove the check in the override Boolean.
        if lvCustomer.Get(SalesHeader."Sell-to Customer No.")then begin
            if lvCustomer."Credit Override" and lvCustomer."Credit Block" then begin
                // At this point allow posting of invoice as well
                SalesHeader.Overridden:=true;
                if SalesHeader.Modify()then;
            end;
            lvCustomer."Credit Override":=false;
            lvCustomer.Modify();
        end;
    end;
    local procedure DownloadFile(Url: Text): Text var
        FileManagement: Codeunit "File Management";
        NewFileName: Text;
        ServerTempFile: Text;
        TempFile: File;
        NewStream: InStream;
        ServerFile: Text;
        FileTxt: Text;
    begin
        ServerFile:=ConvertFromNetwork(Url);
        /* //BCUpgrade DRS      
              if FILE.Exists(ServerFile) then begin
               TempFile.Open(ServerFile);

                  FileTxt := TempFile.Name;
                  while StrPos(FileTxt, '\') <> 0 do
                      FileTxt := CopyStr(FileTxt, 1 + StrPos(FileTxt, '\'));

                  ServerTempFile := ConvertFromNetwork('I:\Temp\' + FileTxt);
              FILE.Copy(ServerFile, ServerTempFile);
                  exit(ServerTempFile);
              end; */
        exit('');
    end;
    local procedure ConvertFromNetwork(URL: Text): Text var
        replacetext: Text;
        startOf: Text;
        POS: Integer;
        newURL: Text;
    begin
        replacetext:='\\daelsvr\darrah\';
        startOf:='I:\';
        POS:=StrPos(URL, startOf);
        if POS = 0 then exit(URL);
        newURL:=CopyStr(URL, POS + 3);
        exit(replacetext + newURL);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Mail Management", 'OnAfterDeleteTempAttachments', '', false, false)]
    local procedure OnAfterDeleteTempAttachmentsOnOutlook(var EmailItem: Record "Email Item")
    begin
    end;
    local procedure AddTheAttachment(var TempEmailItem: Record "Email Item" temporary; PostedDocNo: Code[20])
    var
        RecordLink: Record "Record Link";
        SalesHeader: Record "Sales Header";
        PurchaseHeader: Record "Purchase Header";
        RecordRef: RecordRef;
        RecordID: RecordID;
        Proceed: Option No, Sales, Purch;
        "count": Integer;
        HasFilter: Boolean;
        File: File;
        Prefix: Text[2];
    begin
        Prefix:=CopyStr(PostedDocNo, 1, 2);
        Proceed:=Proceed::No;
        case Prefix of 'SQ': begin
            SalesHeader.Get(SalesHeader."document type"::Quote, PostedDocNo);
            RecordRef.GetTable(SalesHeader);
            RecordID:=RecordRef.RecordId;
            Proceed:=Proceed::Sales;
        end;
        'SO': begin
            SalesHeader.Get(SalesHeader."document type"::Order, PostedDocNo);
            RecordRef.GetTable(SalesHeader);
            RecordID:=RecordRef.RecordId;
            Proceed:=Proceed::Sales;
        end;
        'SI': begin
            SalesHeader.Get(SalesHeader."document type"::Invoice, PostedDocNo);
            RecordRef.GetTable(SalesHeader);
            RecordID:=RecordRef.RecordId;
            Proceed:=Proceed::Sales;
        end;
        'PQ': begin
            PurchaseHeader.Get(PurchaseHeader."document type"::Quote, PostedDocNo);
            RecordRef.GetTable(PurchaseHeader);
            RecordID:=RecordRef.RecordId;
            Proceed:=Proceed::Purch;
        end;
        'PO': begin
            PurchaseHeader.Get(PurchaseHeader."document type"::Order, PostedDocNo);
            RecordRef.GetTable(PurchaseHeader);
            RecordID:=RecordRef.RecordId;
            Proceed:=Proceed::Purch;
        end;
        'PI': begin
            PurchaseHeader.Get(PurchaseHeader."document type"::Invoice, PostedDocNo);
            RecordRef.GetTable(PurchaseHeader);
            RecordID:=RecordRef.RecordId;
            Proceed:=Proceed::Purch;
        end;
        end;
        count:=2;
        HasFilter:=false;
        if Proceed <> Proceed::No then begin
            RecordLink.SetRange("Record ID", RecordID);
            if Proceed = Proceed::Sales then case SalesHeader."Document Type" of SalesHeader."document type"::Quote: begin
                    //BCUpgrade DRS RecordLink.SetRange("Attach to SQ", true);
                    HasFilter:=true;
                end;
                SalesHeader."document type"::Order: begin
                    //BCUpgrade DRS RecordLink.SetRange("Attach to SO", true);
                    HasFilter:=true;
                end;
                SalesHeader."document type"::Invoice: begin
                    //BCUpgrade DRS RecordLink.SetRange("Attach to SI", true);
                    HasFilter:=true;
                end;
                end
            else if Proceed = Proceed::Purch then Case PurchaseHeader."Document Type" of PurchaseHeader."document type"::Quote: begin
                        //BCUpgrade DRS                   RecordLink.SetRange("Attach to PQ", true);
                        HasFilter:=true;
                    end;
                    PurchaseHeader."document type"::Order: begin
                        //BCUpgrade DRS                    RecordLink.SetRange("Attach to PO", true);
                        HasFilter:=true;
                    end;
                    PurchaseHeader."document type"::Invoice: begin
                        //BCUpgrade DRS                RecordLink.SetRange("Attach to PI", true);
                        HasFilter:=true;
                    end;
                    end;
            if RecordLink.FindSet()then repeat if HasFilter then case count of 2: begin
                            TempEmailItem."Attachment File Path 2":=DownloadFile(RecordLink.URL1);
                            TempEmailItem."Attachment Name 2":=RecordLink.Description;
                            count+=1;
                        end;
                        3: begin
                            TempEmailItem."Attachment File Path 3":=DownloadFile(RecordLink.URL1);
                            TempEmailItem."Attachment Name 3":=RecordLink.Description;
                            count+=1;
                        end;
                        4: begin
                            TempEmailItem."Attachment File Path 4":=DownloadFile(RecordLink.URL1);
                            TempEmailItem."Attachment Name 4":=RecordLink.Description;
                            count+=1;
                        end;
                        5: begin
                            TempEmailItem."Attachment File Path 5":=DownloadFile(RecordLink.URL1);
                            TempEmailItem."Attachment Name 5":=RecordLink.Description;
                            count+=1;
                        end;
                        end;
                until RecordLink.Next = 0;
        end;
    end;
}
