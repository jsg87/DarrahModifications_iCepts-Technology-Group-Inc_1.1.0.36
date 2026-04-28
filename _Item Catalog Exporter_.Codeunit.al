Codeunit 50001 "Item Catalog Exporter"
{
/* BCUpgrade DRS Code was not compiled in Nav Table 470 did not exist
    // //IC6.3 11-14-11 Item Catalog Export Engine by Doug Mcintosh, Cost Control Software Inc.
    // //      This Codeunit Leverages the NAV Job Queue to Export a user-definable Item Catalog
    // //      Catalogs can be exported in Text, XML and Excel Formats, and as an Email (attachment), ftp upload, or (Local) File Copy
    // //      Look Ma! No XMLPorts!!! Everything is done right here in this magical Codeunit
    // //      Copyright 2011 by Douglas McIntosh, Cost Control Software, Inc. All Rights Reserved
    // 
    // //      11-27-11 DAM, CCSI - Added Top-Level Table Selection through Parameter String. Syntax as Follows:
    // //      <Tablename>,<Record No Filter for selected Table>
    // //      e.g.  Customer,1065|2215   will create Item Catalog exports for CUSTOMERs 1065 and 2215
    // //      Currently, for Darrah, the only Tables allowed by the Catalog Card Lookup filter are Customer and Vendor
    // //      CANNOT MIX CUSTOMERS AND VENDORS ON THE SAME JOB QUEUE JOB CARD!!! MUST MAKE SEPARATE JOBS FOR CUSTOMERS AND VENDORS!
    // 
    // //      12-08-11 DAM, CCSI - Added ability to extract the "Text" captions for Option Fields, and moved QOH and Option Field updates
    // //      to XML and Excel Export types
    // 
    // //      12-12-11 DAM, CCSI - Added QOH Calc Method to Subtract Qty on SO and Qty on Prod. Planning Lines
    // //      01-05-12 DAM, CCSI - Added "Excluded Items" Logic (see Table 50006 and "Don't Publish on Export" field on Item Table)
    // 
    // //DEHOTFIX 02-23-12 DAM, CCSI - Changed Filename especially for Powerex (Vendor # 16106) THIS IS A TEMPORARY CHANGE!
    // 
    // //DEWINSCP  03-28-12 DAM, CCSI - Changed SendByFTP funcs. to support WinSCP.com FTP Client. See, also, 'Job Queue Setup' change
    // 
    // //IC6.3.1   12-09-14 DAM, CCSI  - Added "-timeout=120" (secs) to FTP 'Open' Command Script for Powerex Slow Response FTP Server
    // 
    // //AP6.7 05/05/16  Doug McIntosh, CCSI
    //   - Code changes to accomodate change in SMTP Mail Codeunit (and underlying DLL)
    // 
    // //IC6.4     11/14/17  Doug McIntosh
    //   - Several Changes to accomodate "Export Copy" (CC a Copy of Exported File via Email)

    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        OkToGo: Boolean;
    begin
        //DEWINSCP START
        WasSuccess := true;
        ErrTxt := '';
        //DEWINSCP FINISH

        JobQueueSetupT.Get;
        CompanyInfoT.Get; //Get Company Name
        SMTPSetupT.Get;//Get Email Setup

        ExportRec := DelChr(Rec."Parameter String", '<>');//Trim Spaces before using as Filter!!! Using ExportRec as a Temp String...
        TopTableName := SelectStr(1, ExportRec); //Get Customer/Vendor name
        RefNo := SelectStr(2, ExportRec);//Get the Range of Customers/Vendors
        TopTableID := 18; //Start out assuming Customer Table
        if TopTableName = 'Vendor' then
            TopTableID := 23; //Change to Vendor if asked for

        TopTableRef.Open(TopTableID); //Get the Top Table into the RecordRef

        CatalogHeaderT.SetFilter("Table Name", TopTableName); //Select Table to Use for who to send Catalogs to (Customer OR Vendor)
        CatalogHeaderT.SetFilter("Reference No.", RefNo); //Use Customer/Vendor Range(s) specified in this Job Queue Entry 'Parameter String'


        if CatalogHeaderT.FindSet then
            repeat
                RefNo := CatalogHeaderT."Reference No."; //Get 'Current' Vendor/Customer
                                                         //  VendorT.SETFILTER("No.",RefNo);
                ExportRec := StrSubstNo('SORTING(No.) WHERE(No.=FILTER(%1))', RefNo);
                //  dummy:= CONFIRM('%1, ' + ExportRec,TRUE,TopTableID);
                TopTableRef.SetView(ExportRec); //Filter for the current Vendor/Customer



                //DEHOTFIX Start
                IsPowerex := (StrPos(RefNo, '16106') > 0);
                //IsPowerex := (RefNo = '16106'); //Check Vendor for Powerex
                //DEHOtFIX Finish

                //01-05-12 Added Code to Set Filter on Item Exclusion Table for CURRENT Vendor/Customer
                //  CatalogExcludedItemT.SETRANGE(Table,CatalogHeaderT."Table Name");
                CatalogExcludedItemT.SetRange("Reference No.", CatalogHeaderT."Reference No.");
                //01-05-12 End


                if (CatalogHeaderT."Export Catalog") then begin
                    //Get the Items/Fields to Export
                    OkToGo := true;
                    if (not (TopTableRef.FindSet)) then
                        OkToGo := false;
                    CatalogItemsT.SetRange("Reference No.", RefNo);
                    if (not (CatalogItemsT.FindSet)) then
                        OkToGo := false;
                    CatalogFieldsT.SetRange("Reference No.", RefNo);
                    if (not (CatalogFieldsT.FindSet)) then
                        OkToGo := false;


                    if OkToGo then begin  //If BOTH the Customer's Items AND Fields are present, then we're good to go!
                                          //IC6.4 Start - Send Catalog and possibly a Copy
                        CreateCatalog(false); //Create and Export Main Catalog File
                        if CatalogHeaderT."Export a Copy" then
                            CreateCatalog(true); //Create and Email a Catalog File Copy
                                                 //IC6.4 Finish
                    end;

                end;
            until CatalogHeaderT.Next = 0;

        //DEWINSCP START
        if ErrTxt <> '' then
            Error(ErrTxt); //Return an Error to the Job Queue Dispatcher
        //DEWINSCP FINISH
    end;

    var
        VendorT: Record Vendor;
        CompanyInfoT: Record "Company Information";
        SMTPSetupT: Record "SMTP Mail Setup";
        JobQueueSetupT: Record 470;
        CatalogHeaderT: Record "Catalog Header";
        ThisCatalogHeaderT: Record "Catalog Header";
        CatalogItemsT: Record "Item Catalog Items";
        CatalogFieldsT: Record "Item Catalog Fields";
        CatalogExcludedItemT: Record "Item Catalog Excluded Item";
        TopTableRef: RecordRef;
        ItemT: Record Item;
        ExportFileName: Text[1024];
        ThisRecord: RecordRef;
        ThisField: FieldRef;
        ExportRec: Text[1024];
        ThisFieldText: Text[260];
        CodeTemp: Code[260];
        IntTemp: Integer;
        DecTemp: Decimal;
        DateTemp: Date;
        Delimiter: Char;
        CR: Char;
        QUOTE: Char;
        TopTableName: Text[80];
        TopTableID: Integer;
        CustNo: Code[80];
        RefNo: Code[80];
        OutFile: File;
        TestStream: OutStream;
        Recipient: Text[260];
        Body: Text[260];
        Subject: Text[260];
        MailSent: Boolean;
        SMTPMail: Codeunit "SMTP Mail";
        HtmlFormatted: Text[1024];
        ExcludedItem: Boolean;
        dummy: Boolean;
        TXT_FtpCommandsFileName: label 'catcmds.txt';
        TXT_MasterCommandsFileName: label 'catftp.bat';
        TXT_ExportFileName: label 'catexp';
        XMLFieldStart: label '    <';
        TXT_PowerexExportFileName: label 'Powerex_Inventory';
        IsPowerex: Boolean;
        ScrubInString: Text[1024];
        ScrubOutString: Text[1024];
        "--DEWINSCP": Integer;
        WasSuccess: Boolean;
        ErrTxt: Text[1024];


    procedure CreateCatalog(SendCopy: Boolean)
    var
        FileFormat: Integer;
    begin
        //IC6.4 Function Added - Code moved from OnRun

        //IC6.4 Start - Moved this Line from OnRun, too, and Added Argument to Function Call
        SetDelimiter(SendCopy); //Set Field Delimiter and other Char constants for this Customer/Vendor (Delimiter used only for Flat File)
        //IC6.4 Finish

        //      dummy := CONFIRM('I am ok to go',TRUE);
        CatalogFieldsT.SetCurrentkey("Export Order");
        //User can specify the Export Order of Fields (honored throughout this codeunit)
        //Create the Export File in the Proper Format. This file will be created (temporarily) at the location specified in Job Queue Setup


        //DEHOTFIX Start
        if IsPowerex then //Powerex Vendor Number THEN
            ExportFileName := JobQueueSetupT."Queue Work Location" + TXT_PowerexExportFileName //Form fully-qualified export file path
        else
            ExportFileName := JobQueueSetupT."Queue Work Location" + TXT_ExportFileName; //Form fully-qualified export file path
        //DEHOTFIX Finish

        //IC6.4 Start - Choose File Format depending on whether a Main Catalog Send or a Copy Send
        if not SendCopy then
            FileFormat := CatalogHeaderT."Export File Type"
        else
            FileFormat := CatalogHeaderT."CC  Export File Type";

        // IF(CatalogHeaderT."Export File Type" = CatalogHeaderT."Export File Type"::Text) THEN
        //   MakeFlatFile;
        // IF(CatalogHeaderT."Export File Type" = CatalogHeaderT."Export File Type"::XML) THEN
        //   MakeXMLFile;
        //  IF(CatalogHeaderT."Export File Type" = CatalogHeaderT."Export File Type"::Excel) THEN
        //    MakeExcelFile;

        if (FileFormat = CatalogHeaderT."export file type"::Text) then
            MakeFlatFile;
        if (FileFormat = CatalogHeaderT."export file type"::Xml) then
            MakeXMLFile;
        if (FileFormat = CatalogHeaderT."export file type"::Excel) then
            MakeExcelFile;
        //IC6.4 FInish

        //IC6.4 Start - Send by Email Only if a Catalog COPY

        //Now Send It!
        if not SendCopy then begin
            if (CatalogHeaderT."Export Method" = CatalogHeaderT."export method"::Email) then
                SendByMail;

            //DEWINSCP START
            if (CatalogHeaderT."Export Method" = CatalogHeaderT."export method"::ftp) then
                if JobQueueSetupT."Use WinSCP for FTP" then
                    SendByFtp
                else
                    SendByFtpOrig; //Else, use the WIndows FTP Client
                                   //DEWINSCP FINISH

            if (CatalogHeaderT."Export Method" = CatalogHeaderT."export method"::File) then
                SendByFile; //Not Implemented yet

        end else
            SendCopyByMail; //Use Custom Email Func. for Catalog COPY

        //IC6.4 Finish

        //Clean up the Export File
        if Exists(ExportFileName) then
            Erase(ExportFileName); //Get rid of the (temporary) export file (only used to make the export)
    end;


    procedure MakeFlatFile()
    var
        FirstField: Boolean;
        TempFieldType: Text[30];
    begin
        //Make a "Delmiited" "Flat File"

        OutFile.TextMode(true);

        //DEHOTFIX Start
        if IsPowerex then //Powerex Vendor Number
            ExportFileName := ExportFileName + '.csv'
        else
            ExportFileName := ExportFileName + '.txt'; //Add file extension to Export File Path
        //DEHOTFIX Finish

        if Exists(ExportFileName) then
            Erase(ExportFileName); //Get rid of the (temporary) export file (only used to make the export)
        OutFile.Create(ExportFileName);

        if (CatalogHeaderT."Include Headers") then begin
            ExportRec := '';
            CatalogFieldsT.FindSet;
            FirstField := false;
            repeat
                if FirstField then
                    ExportRec := ExportRec + (Format(Delimiter)); //Skip the Delimiter for the first field in Record
                ExportRec := ExportRec + (Format(QUOTE));
                ExportRec := ExportRec + (DelChr(CatalogFieldsT."Field Caption", '<>'));//Trim spaces from begin and end of string
                ExportRec := ExportRec + (Format(QUOTE));
                FirstField := true; //Suppress the Field Delim. for First Field only
            until CatalogFieldsT.Next = 0;
            OutFile.Write(ExportRec); //Write Headers
        end;

        if CatalogItemsT.FindSet then
            repeat //Next Posting Group Range
                ItemT.SetFilter(ItemT."Gen. Prod. Posting Group", CatalogItemsT."Item Filter"); //Filter on Item Range
                                                                                                //OutFile.WRITE('Gen. Prod Posting Group = ' + CatalogItemsT."Item Filter"); //DIAGNOSTIC
                if (ItemT.FindSet) then
                    repeat
                        CatalogFieldsT.FindSet; //Start at the First Field Record (Start a new Export Record)
                        ThisRecord.GetTable(ItemT);
                        FirstField := false;
                        ExportRec := '';

                        //01-05-12 Added/Modified Code for "Excluded Items" Handling
                        //Exclude Item IF Found in Excluded Items for THIS Catalog, OR if Excluded for ALL Catalogs (ItemT."Don't Publish on Export")
                        CatalogExcludedItemT.SetRange("Item No.", ItemT."No.");
                        ExcludedItem := (CatalogExcludedItemT.FindSet) or (ItemT."Don't Publish on Export");
                        if not ((QtyOnHandProcessing) or ExcludedItem) then begin //Skip this Record if Return Value OR ExcludedItem is TRUE
                                                                                  //01-05-12 End

                            repeat
                                ThisField := ThisRecord.Field(CatalogFieldsT.FieldID); //Get this Field
                                if FirstField then
                                    ExportRec := ExportRec + (Format(Delimiter)); //Skip the Delimiter for the first field in Record
                                if (CatalogFieldsT."Field Class" = 'FlowField') then
                                    ThisField.CalcField; //Calc FlowField
                                if CatalogFieldsT."Field Name" <> 'Inventory' then  //Inventory Field Text already Returned
                                    ThisFieldText := (DelChr(Format(ThisField.Value), '<>')) //Convert any Field Type to Text
                                else
                                    QtyOnHandProcessing; //Handlethe Inventory (QOH) Field REALLY special!!!
                                if CatalogFieldsT."Field Type" = 'Option' then
                                    ThisFieldText := Format(ThisField); //Have to do this to get the Option "text"
                                if (CatalogFieldsT.Special) then
                                    FieldProcessing; //Handle any (perhaps additional) special case field calculations
                                ScrubCommas; //IF Comma-Delimited, remove commas from Numerics!
                                if (CatalogFieldsT."Export Field Type" = 'Text') or (CatalogFieldsT."Export Field Type" = 'Code') then
                                    ExportRec := ExportRec + (Format(QUOTE));
                                ExportRec := ExportRec + ThisFieldText; //Add the "value" to Record
                                if (CatalogFieldsT."Export Field Type" = 'Text') or (CatalogFieldsT."Export Field Type" = 'Code') then
                                    ExportRec := ExportRec + (Format(QUOTE));
                                FirstField := true; //Suppress the Field Delim. for First Field only
                            until CatalogFieldsT.Next = 0;
                            OutFile.Write(ExportRec);//Write the Record!
                        end;//End Skip Record
                    until ItemT.Next = 0;
            until CatalogItemsT.Next = 0;
        OutFile.TRUNC;
        OutFile.Close; //Create a Delimited Export Flat File
    end;


    procedure MakeXMLFile()
    var
        FirstField: Boolean;
    begin
        //This function creates a 'Generic' XML File for the Catalog

        OutFile.TextMode(true);
        ExportFileName := ExportFileName + '.xml'; //Add file extension to Export File Path
        if Exists(ExportFileName) then
            Erase(ExportFileName); //Get rid of the (temporary) export file (only used to make the export)
        OutFile.Create(ExportFileName);

        //Write XML File Header
        //OutFile.WRITE('<?xml version="1.0" encoding="UTF-8" standalone="no"?>');
        OutFile.Write('<?xml version="1.0" ?>');
        OutFile.Write('<Root>');
        //OutFile.WRITE('<XML.Item>');
        //Now start writing records
        if CatalogItemsT.FindSet then
            repeat //Next Item Range
                   //ItemT.SETFILTER("No.",CatalogItemsT."Item Filter"); //Filter on Item Range
                ItemT.SetFilter(ItemT."Gen. Prod. Posting Group", CatalogItemsT."Item Filter"); //Filter on Item Range
                if (ItemT.FindSet) then
                    repeat
                        CatalogFieldsT.FindSet; //Start at the First Field Record (Start a new Export Record)
                        ThisRecord.GetTable(ItemT);
                        FirstField := true;
                        ExportRec := '';
                        repeat
                            ThisField := ThisRecord.Field(CatalogFieldsT.FieldID); //Get this Field
                            if FirstField then
                                OutFile.Write('  <Item>');
                            if (CatalogFieldsT."Field Class" = 'FlowField') then
                                ThisField.CalcField; //Calc FlowField
                            if CatalogFieldsT."Field Name" <> 'Inventory' then  //Inventory Field Text already Returned
                                ThisFieldText := (DelChr(Format(ThisField.Value), '<>')) //Convert any Field Type to Text
                            else
                                QtyOnHandProcessing; //Handlethe Inventory (QOH) Field REALLY special!!!
                            if CatalogFieldsT."Field Type" = 'Option' then
                                ThisFieldText := Format(ThisField); //Have to do this to get Option "text"
                            if (CatalogFieldsT.Special) then
                                FieldProcessing; //Handle any special case field calculations
                            ExportRec := '    <Field>name=' + Format(QUOTE) + MakeXMLData(CatalogFieldsT."Field Caption") + Format(QUOTE);
                            ExportRec := ExportRec + ' value=' + Format(QUOTE) + MakeXMLData(ThisFieldText) + Format(QUOTE);
                            //Add the "value" to Record
                            ExportRec := ExportRec + ('</Field>');
                            OutFile.Write(ExportRec);//Write the Field XML
                            FirstField := false; //Suppress the Field Delim. for First Field only
                        until CatalogFieldsT.Next = 0;
                        OutFile.Write('  </Item>');//Finish the Record!
                    until ItemT.Next = 0;
            until CatalogItemsT.Next = 0;

        //Now finish the XML
        OutFile.Write('</Root>');
        OutFile.TRUNC;
        OutFile.Close; //Create a generic XML File
    end;


    procedure MakeExcelFile()
    var
        FirstField: Boolean;
    begin
        //This makes an ersatz Excel-formatted XML file that should open directly into MS Excel

        OutFile.TextMode(true);
        ExportFileName := ExportFileName + '.xml'; //Add file extension to Export File Path
        if Exists(ExportFileName) then
            Erase(ExportFileName); //Get rid of the (temporary) export file (only used to make the export)
        OutFile.Create(ExportFileName);

        //First, let's get the Excel XML Header out of the way...
        OutFile.Write('<?xml version="1.0"?>');
        OutFile.Write('<?mso-application progid="Excel.Sheet"?>');
        OutFile.Write('<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet"');
        OutFile.Write(' xmlns:o="urn:schemas-microsoft-com:office:office"');
        OutFile.Write(' xmlns:x="urn:schemas-microsoft-com:office:excel"');
        OutFile.Write(' xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet"');
        OutFile.Write(' xmlns:html="http://www.w3.org/TR/REC-html40">');
        OutFile.Write(' <ExcelWorkbook xmlns="urn:schemas-microsoft-com:office:excel">');
        OutFile.Write('  <ProtectWindows>False</ProtectWindows>');
        OutFile.Write(' </ExcelWorkbook>');
        //Style Sheet
        OutFile.Write(' <Styles>');
        OutFile.Write('  <Style ss:ID="Default" ss:Name="Normal">'); //Non-Currency Numeric Style
        OutFile.Write('   <Alignment ss:Vertical="Bottom"/>');
        OutFile.Write('   <Borders/>');
        OutFile.Write('   <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#000000"/>');
        OutFile.Write('   <Interior/>');
        OutFile.Write('   <NumberFormat/>');
        OutFile.Write('   <Protection/>');
        OutFile.Write('  </Style>');
        OutFile.Write('  <Style ss:ID="s62">'); //Default (Text) Style
        OutFile.Write('   <Alignment ss:Vertical="Bottom"/>');
        OutFile.Write('   <Borders/>');
        OutFile.Write('   <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#000000"/>');
        OutFile.Write('   <Interior/>');
        OutFile.Write('  </Style>');
        OutFile.Write('  <Style ss:ID="s63">'); //"Currency" Style (See 'Export Field Type')
        OutFile.Write('   <Alignment ss:Vertical="Bottom"/>');
        OutFile.Write('   <Borders/>');
        OutFile.Write('   <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#000000"/>');
        OutFile.Write('   <Interior/>');
        OutFile.Write('   <NumberFormat ss:Format="Fixed"/>');
        OutFile.Write('   <Protection/>');
        OutFile.Write('  </Style>');
        OutFile.Write('  <Style ss:ID="s64">'); //Header Style
        OutFile.Write('   <Font ss:FontName="Calibri" x:Family="Swiss" ss:Size="11" ss:Color="#000000"');
        OutFile.Write('    ss:Bold="1"/>');
        OutFile.Write('  </Style>');
        OutFile.Write(' </Styles>');

        //Calculate the total number of Rows
        IntTemp := 2;//Start out counting the Header Row and a fudge factor of 1 row
        repeat
            ItemT.SetFilter("No.", CatalogItemsT."Item Filter"); //Filter on Item Range
            if (ItemT.FindSet) then
                IntTemp := IntTemp + ItemT.Count; //Accumulate the Items per selected Category
        until CatalogItemsT.Next = 0;

        //Write the Number of Columns and Rows
        OutFile.Write(' <Worksheet ss:Name="Sheet1">');
        OutFile.Write('  <Table ss:ExpandedColumnCount="' + Format(CatalogFieldsT.Count) +
        '" ss:ExpandedRowCount="' + Format(IntTemp) + '" x:FullColumns="1"');
        OutFile.Write('   x:FullRows="1" ss:DefaultRowHeight="15">');

        //Set Colunn Widths
        CatalogFieldsT.FindSet;
        repeat
            ExportRec := CatalogFieldsT."Field Caption";
            IntTemp := CatalogFieldsT."Field Len";
            if (IntTemp > 40) then
                IntTemp := 40; //Limit the Column Width to 40 Chars to avoid ridiculously-wide columns
            if (StrLen(ExportRec) > IntTemp) then
                IntTemp := StrLen(ExportRec); //If Column Header Len > Field Len, then use the Header's Width
            DecTemp := 8 + (IntTemp * 5.5); //Constant might need adjustment if Font Size Changes

            OutFile.Write('   <Column ss:Width="' + Format(DecTemp) + '"/>'); //Set Column Width
        until CatalogFieldsT.Next = 0; //Set Column Widths

        //Now, write Column Headers if desired
        if (CatalogHeaderT."Include Headers") then begin
            OutFile.Write('   <Row ss:AutoFitHeight="0" ss:StyleID="s64">');
            CatalogFieldsT.FindSet;
            repeat
                OutFile.Write('    <Cell><Data ss:Type="String">' + CatalogFieldsT."Field Caption" + '</Data></Cell>'); //Write Column Name
            until CatalogFieldsT.Next = 0;
            OutFile.Write('   </Row>');
        end;

        //Now Write the Data Rows
        if CatalogItemsT.FindSet then //Start at the top of the selected Item Categories
            repeat //Next Item Range
                ItemT.SetFilter("No.", CatalogItemsT."Item Filter"); //Filter on Item Range
                if (ItemT.FindSet) then
                    repeat
                        CatalogFieldsT.FindSet; //Start at the First Field Record (Start a new Export Record)
                        ThisRecord.GetTable(ItemT);
                        FirstField := true;
                        ExportRec := '';
                        repeat
                            ThisField := ThisRecord.Field(CatalogFieldsT.FieldID); //Get this Field
                            if FirstField then
                                OutFile.Write('   <Row ss:AutoFitHeight="0">'); //Start a new Row
                            if (CatalogFieldsT."Field Class" = 'FlowField') then
                                ThisField.CalcField; //Calc FlowField
                            if CatalogFieldsT."Field Name" <> 'Inventory' then  //Inventory Field Text already Returned
                                ThisFieldText := (DelChr(Format(ThisField.Value), '<>')) //Convert any Field Type to Text
                            else
                                QtyOnHandProcessing; //Handlethe Inventory (QOH) Field REALLY special!!!
                            if CatalogFieldsT."Field Type" = 'Option' then
                                ThisFieldText := Format(ThisField); //Have to do this to get Option "text"
                            if (CatalogFieldsT.Special) then
                                FieldProcessing; //Handle any special case field calculations

                            //    <Cell><Data ss:Type="String">celldata</Data></Cell>
                            if ((CatalogFieldsT."Export Field Type" = 'Text') or
                            (CatalogFieldsT."Export Field Type" = 'Code') or
                            (CatalogFieldsT."Export Field Type" = 'Date')) then begin
                                OutFile.Write('    <Cell><Data ss:Type="String">' + ThisFieldText + '</Data></Cell>');
                            end;

                            //    <Cell ss:StyleID="s62"><Data ss:Type="Number">celldata</Data></Cell>
                            if (CatalogFieldsT."Export Field Type" = 'Decimal') or (CatalogFieldsT."Export Field Type" = 'Integer') then begin
                                OutFile.Write('    <Cell ss:StyleID="s62"><Data ss:Type="Number">' + ThisFieldText + '</Data></Cell>');
                            end;

                            //    <Cell ss:StyleID="s63"><Data ss:Type="Number">celldata</Data></Cell>
                            if (CatalogFieldsT."Export Field Type" = 'Currency') then begin
                                OutFile.Write('    <Cell ss:StyleID="s63"><Data ss:Type="Number">' + ThisFieldText + '</Data></Cell>');
                            end;

                            FirstField := false; //Write the Row Tag before First Field only
                        until CatalogFieldsT.Next = 0;
                        OutFile.Write('   </Row>');
                    until ItemT.Next = 0;
            until CatalogItemsT.Next = 0;

        //Close the XML up
        OutFile.Write('  </Table>');
        OutFile.Write(' </Worksheet>');
        OutFile.Write('</Workbook>');
        OutFile.TRUNC;
        OutFile.Close; //Create an Excel-Specific XML File
    end;


    procedure MakePdfFile()
    begin
    end;


    procedure SendByMail()
    begin
        //Now email it!

        Recipient := DelChr(CatalogHeaderT."Export Destination", '=');//Trim ALL spaces!
        Subject := StringSubstitution(CatalogHeaderT."Email Subject");
        Body := StringSubstitution(CatalogHeaderT."Email Body");
        Body := 'This is an Automated Email. Do Not Reply!' + Format(CR) + Format(CR) + Body;

        SMTPMail.CreateMessage(CompanyInfoT.Name, SMTPSetupT.NoReplyAddress, Recipient, Subject, Body, false);//The FALSE makes it Plaintext
        SMTPMail.AddAttachment(ExportFileName); //Attach a file
        SMTPMail.Send; //Create and Send a POP email in Plain Text format directly (not involving Outlook or Exchange)
        Sleep(1000); //AP6.7 - Line Added to Allow time for filesystem to catch up to help avoid "File In Use" error (See also CU 400)
    end;


    procedure SendCopyByMail()
    begin
        //IC6.4 Function Added to send Catalog COPY via Email

        //Now email it!

        Recipient := DelChr(CatalogHeaderT."CC Email Addresses", '=');//Trim ALL spaces!
        Subject := StringSubstitution(CatalogHeaderT."CC Email Subject");
        Body := StringSubstitution(CatalogHeaderT."Email Body" + Format(CR) + Format(CR) +
        'The attached File is the exact same Information that was sent to %1');
        if (CatalogHeaderT."Export File Type" <> CatalogHeaderT."CC  Export File Type") then
            Body := Body + ', but in a different File Format';
        Body := Body + '.' + Format(CR) + Format(CR) + 'Please Review.';
        Body := 'This is an Automated Email. Do Not Reply!' + Format(CR) + Format(CR) + Body;

        SMTPMail.CreateMessage(CompanyInfoT.Name, SMTPSetupT.NoReplyAddress, Recipient, Subject, Body, false);//The FALSE makes it Plaintext
        SMTPMail.AddAttachment(ExportFileName); //Attach a file
        SMTPMail.Send; //Create and Send a POP email in Plain Text format directly (not involving Outlook or Exchange)
        Sleep(1000); //AP6.7 - Line Added to Allow time for filesystem to catch up to help avoid "File In Use" error (See also CU 400)
    end;


    procedure CreateFtpScripts(): Text[1024]
    var
        FtpCommandsFile: File;
        MasterCommandsFile: File;
        FtpWorkfilePath: Text[1024];
        FtpBatchFilePath: Text[1024];
    begin
        //DEWINSCP

        //Creates a 'Script' for the WinSCP ftp Client
        //Also Creates a DOS 'Batch' File that will actually do the running of the ftp client
        //Like everything else in this codeunit, these files are created where specified in the 'Job Queue Work Location'

        FtpWorkfilePath := JobQueueSetupT."Queue Work Location" + TXT_FtpCommandsFileName; //Create Fully-Qualified Path
        FtpCommandsFile.TextMode(true);
        if Exists(FtpWorkfilePath) then
            Erase(FtpWorkfilePath);
        FtpCommandsFile.Create(FtpWorkfilePath);
        //Write the ftp login commands

        //DEWINSCP START
        FtpCommandsFile.Write('option confirm off'); //for WinSCP
        FtpCommandsFile.Write('option batch abort'); //for WinSCP

        //IC6.3.1 Start - Add '-timeout=120' to OPEN Command for Powerex Slow Server
        FtpCommandsFile.Write('open ftp://' + CatalogHeaderT."FTP Destination Username" + ':' +
        CatalogHeaderT."FTP Destination Password" + '@' + CatalogHeaderT."Export Destination" +
        ' -timeout=120'); //for WinSCP
        //IC6.3.1 Finish

        //FtpCommandsFile.WRITE(CatalogHeaderT."FTP Destination Username");
        //FtpCommandsFile.WRITE(CatalogHeaderT."FTP Destination Password");
        //DEWINSCP FINISH

        if (CatalogHeaderT."FTP Destination Directory") <> '' then
            FtpCommandsFile.Write('cd ' + CatalogHeaderT."FTP Destination Directory");
        //if not blank, change to specific directory on ftp server
        //Ok, now write the actual ftp commands
        FtpCommandsFile.Write('put ' + ExportFileName); //This command is where all the REAL work is done

        //DEWINSCP START
        //FtpCommandsFile.WRITE('quit');
        FtpCommandsFile.Write('exit'); //WinSCP
        //DEWINSCP FINISH

        FtpCommandsFile.TRUNC; //Make sure Commands File ends 'here'
        FtpCommandsFile.Close; //Done making this file

        //Now, create a Batch file to run the ftp client from the "command line"
        FtpBatchFilePath := JobQueueSetupT."Queue Work Location" + TXT_MasterCommandsFileName; //Create Fully-Qualified Path
        MasterCommandsFile.TextMode(true);
        if Exists(FtpBatchFilePath) then
            Erase(FtpBatchFilePath);
        MasterCommandsFile.Create(FtpBatchFilePath);

        //DEWINSCP START
        MasterCommandsFile.Write('WinSCP.com /script=' + FtpWorkfilePath); //WinSCP

        //Now write the ftp commmand   ftp -s:"FtpCommandsFile" ftpserver into a DOS batch file
        //MasterCommandsFile.WRITE('ftp -s:' + FORMAT(QUOTE) + FtpWorkfilePath + FORMAT(QUOTE) + ' ' + CatalogHeaderT."Export Destination");

        //DEWINSCP FINISH

        MasterCommandsFile.TRUNC;
        MasterCommandsFile.Close;
        exit(FtpBatchFilePath);
    end;


    procedure SendByFtp()
    var
        WshShell: Automation WshShell;
        RunModally: Boolean;
        WindowsStyle: Integer;
        FtpBatchFile: Text[1024];
        RC: Integer;
    begin
        //DEWINSCP Numerous Changes to support WinSCP FTP Client

        //Send the Export File via FTP Protocol USING THE WinSCP.com Application

        FtpBatchFile := CreateFtpScripts;

        if ISCLEAR(WshShell) then
            Create(WshShell);
        RunModally := true; //Wait for completion
        WindowsStyle := 0; //Run 'silently' (No Window). Change to '1' to display a DOS Window while the ftp client is uploading the file
        RC := WshShell.Run(FtpBatchFile, WindowsStyle, RunModally); //Execute the Batch File created in 'CreateFtpScripts', above

        WasSuccess := (RC = 0);

        if not WasSuccess then
            ErrTxt := 'FTP Delivery Failed. See Log File at ' + JobQueueSetupT."WinSCP Log File Path";

        Clear(WshShell);
    end;


    procedure CreateFtpScriptsOrig(): Text[1024]
    var
        FtpCommandsFile: File;
        MasterCommandsFile: File;
        FtpWorkfilePath: Text[1024];
        FtpBatchFilePath: Text[1024];
    begin
        //Creates a 'Script' for the WINDOWS ftp Client (See the ftp '-s:' run-time argument)
        //Also Creates a DOS 'Batch' File that will actually do the running of the ftp client
        //Like everything else in this codeunit, these files are created where specified in the 'Job Queue Work Location'

        FtpWorkfilePath := JobQueueSetupT."Queue Work Location" + TXT_FtpCommandsFileName; //Create Fully-Qualified Path
        FtpCommandsFile.TextMode(true);
        if Exists(FtpWorkfilePath) then
            Erase(FtpWorkfilePath);
        FtpCommandsFile.Create(FtpWorkfilePath);
        //Write the ftp login commands
        FtpCommandsFile.Write(CatalogHeaderT."FTP Destination Username");
        FtpCommandsFile.Write(CatalogHeaderT."FTP Destination Password");
        if (CatalogHeaderT."FTP Destination Directory") <> '' then
            FtpCommandsFile.Write('cd ' + CatalogHeaderT."FTP Destination Directory");
        //if not blank, change to specific directory on ftp server
        //Ok, now write the actual ftp commands
        FtpCommandsFile.Write('put ' + ExportFileName); //This command is where all the REAL work is done
        FtpCommandsFile.Write('quit');
        FtpCommandsFile.TRUNC; //Make sure Commands File ends 'here'
        FtpCommandsFile.Close; //Done making this file

        //Now, create a Batch file to run the ftp client from the "command line"
        FtpBatchFilePath := JobQueueSetupT."Queue Work Location" + TXT_MasterCommandsFileName; //Create Fully-Qualified Path
        MasterCommandsFile.TextMode(true);
        if Exists(FtpBatchFilePath) then
            Erase(FtpBatchFilePath);
        MasterCommandsFile.Create(FtpBatchFilePath);
        //Now write the ftp commmand   ftp -s:"FtpCommandsFile" ftpserver into a DOS batch file
        MasterCommandsFile.Write('ftp -s:' + Format(QUOTE) + FtpWorkfilePath + Format(QUOTE) + ' ' + CatalogHeaderT."Export Destination");
        MasterCommandsFile.TRUNC;
        MasterCommandsFile.Close;
        exit(FtpBatchFilePath);
    end;


    procedure SendByFtpOrig()
    var
        WshShell: Automation WshShell;
        RunModally: Boolean;
        WindowsStyle: Integer;
        FtpBatchFile: Text[1024];
    begin
        //Send the Export File via FTP Protocol USING THE WINDOWS FTP CLIENT

        FtpBatchFile := CreateFtpScriptsOrig; //DEWINSCP

        if ISCLEAR(WshShell) then
            Create(WshShell);
        RunModally := true; //Wait for completion
        WindowsStyle := 0; //Run 'silently' (No Window). Change to '1' to display a DOS Window while the ftp client is uploading the file
        WshShell.Run(FtpBatchFile, WindowsStyle, RunModally); //Execute the Batch File created in 'CreateFtpScripts', above
        Clear(WshShell);
    end;


    procedure SendByFile()
    begin
    end;


    procedure SendErrorEmail()
    begin
    end;


    procedure FieldProcessing()
    var
        SalesLineDiscount: Record "Sales Line Discount";
        QuantityAvail: Decimal;
        CustomerPrice: Decimal;
    begin
        //Fields marked 'Special' are directed here before being written to export file
        //However, if the 'Inventory' Field is called-for, then the processing in QtyOnHandProcessing, below, is done FIRST.
        //This Function is where most, if not all, Customer-Specific Modifications will be done
        //Think of this function as kind of an 'OnBeforePutRecord' Trigger in an Data/XMLPort; but for ALL Exported Fields
        //'ThisFieldText' is a Global that contains what will actually be written to the Export File as the "Field Value"
        //On Entry, 'ThisFieldText' will already contain a "text" version of the 'Raw' Field Data

        //If this Discount calculation is needed for Darrah, must fix the reference to CustNo
        //IF(CatalogFieldsT."Field Name" = 'Unit Price') THEN BEGIN //Figure Discounted Price
        //  SalesLineDiscount.SETRANGE(Type,SalesLineDiscount.Type::Item);
        //  SalesLineDiscount.SETRANGE("Sales Type",SalesLineDiscount."Sales Type"::Customer);
        //  SalesLineDiscount.SETRANGE("Sales Code",CustNo);
        //  SalesLineDiscount.SETRANGE(Code,ItemT."No.");
        //  SalesLineDiscount.SETRANGE("Starting Date",0D,WORKDATE);
        //  SalesLineDiscount.SETFILTER("Ending Date",'%1|>=%2',0D,WORKDATE);
        //  IF SalesLineDiscount.FIND('-') THEN BEGIN
        //    DecTemp := ROUND(ItemT."Unit Price" - ((SalesLineDiscount."Line Discount %" /100) * ItemT."Unit Price"),0.01);
        //  END ELSE
        //     DecTemp := ROUND(ItemT."Unit Price",0.01);
        //  ThisFieldText := FormatDecimal(DecTemp,2); //Make sure Export value has 2 decimal places
        //END;
    end;


    procedure QtyOnHandProcessing() SkipRec: Boolean
    var
        DateFilterTemp: Date;
        RawCount: Decimal;
        PurchLine: Record "Purchase Line";
    begin
        //Handler for the Inventory (Quantity On Hand) field set on the Catalog Card
        //This is "self-feeding" (Inventory CALCFIELDS is done right here)
        //On Exit, ThisFieldText contains the "value" to use, and the Return Boolean is TRUE if the entire Record should be 'Skipped'

        Clear(ItemT."Date Filter"); //Release any Date Filter

        ItemT.CalcFields(Inventory);
        DecTemp := ItemT.Inventory; //Convert to Numeric for easier Limits checking
        RawCount := DecTemp; //Stash this Raw Count (no SOs or POs considered)
        ThisFieldText := Format(DecTemp); //And also Convert to String
        //DateFilterTemp :=  FORMAT(TODAY);
        if CatalogHeaderT."QOH SO-PO Date Range" <> '' then
            DateFilterTemp := CalcDate(CatalogHeaderT."QOH SO-PO Date Range", Today);

        //dummy := CONFIRM('Entering with QOH = %1',TRUE,ThisFieldText);

        //SETFILTER("Field in table",'%1..%2',FromDate,ToDate);


        //First we find out what the "adjusted" Qty will be, considering SOs, POs, or Both
        case CatalogHeaderT."Qty. On Hand Calc Method" of
            CatalogHeaderT."qty. on hand calc method"::"Subtract SO Qtys":
                begin
                    ItemT.SetFilter("Date Filter", '%1..%2', Today, DateFilterTemp);
                    //    ItemT.SETRANGE("Date Filter",TODAY,CALCDATE('10D',TODAY));
                    ItemT.CalcFields("Qty. on Sales Order");
                    DecTemp := ItemT.Inventory - ItemT."Qty. on Sales Order"; //Calc. qty. that can "ship" NOW
                    ThisFieldText := Format(DecTemp);
                end;
            CatalogHeaderT."qty. on hand calc method"::"Add PO Qtys":
                begin
                    ItemT.SetFilter("Date Filter", '%1..%2', Today, DateFilterTemp);
                    ItemT.CalcFields("Qty. on Purch. Order");
                    DecTemp := ItemT.Inventory + ItemT."Qty. on Purch. Order"; //Calc. qty. that can "ship" NOW
                    ThisFieldText := Format(DecTemp);
                end;
            CatalogHeaderT."qty. on hand calc method"::Both:
                begin
                    ItemT.SetFilter("Date Filter", '%1..%2', Today, DateFilterTemp);
                    ItemT.CalcFields("Qty. on Sales Order", "Qty. on Purch. Order");
                    DecTemp := ItemT.Inventory + ItemT."Qty. on Purch. Order" - ItemT."Qty. on Sales Order"; //Calc. qty. that can "ship" NOW
                    ThisFieldText := Format(DecTemp);
                end;
            CatalogHeaderT."qty. on hand calc method"::"Subtract Qtys on SOs and Planning Lines":
                begin
                    ItemT.SetFilter("Date Filter", '%1..%2', Today, DateFilterTemp);
                    ItemT.CalcFields("Qty. on Sales Order", "Qty. on Planning Lines");
                    DecTemp := ItemT.Inventory - (ItemT."Qty. on Sales Order" + ItemT."Qty. on Planning Lines"); //Calc. qty. that can "ship" NOW
                    ThisFieldText := Format(DecTemp);
                end;
        end; //End CASE

        //Now see if Limits need to be checked
        if DecTemp < CatalogHeaderT."QOH Low Limit" then begin
            case CatalogHeaderT."For QOH Less than Low Limit" of
                CatalogHeaderT."for qoh less than low limit"::"Use Zero Qty":
                    begin
                        DecTemp := 0;
                        ThisFieldText := Format(DecTemp);
                    end;
                CatalogHeaderT."for qoh less than low limit"::"Use Low Stock Text":
                    begin
                        DecTemp := 0;
                        ThisFieldText := CatalogHeaderT."Low Stock Msg";
                    end;
                CatalogHeaderT."for qoh less than low limit"::"Skip This Item":
                    begin
                        SkipRec := true; //Setup to Skip this Record ENTIRELY
                    end;
                CatalogHeaderT."for qoh less than low limit"::"Expect Date",
                CatalogHeaderT."for qoh less than low limit"::"Skip Unless Expected":
                    begin
                        if (CatalogHeaderT."Qty. On Hand Calc Method" = CatalogHeaderT."qty. on hand calc method"::Normal) or
                        (CatalogHeaderT."Qty. On Hand Calc Method" = CatalogHeaderT."qty. on hand calc method"::"Subtract SO Qtys") then begin
                            ThisFieldText := CatalogHeaderT."Low Stock Msg"; //Start out assuming the worst (No POs within PO/SO Date range)
                            PurchLine.SetFilter("No.", ItemT."No.");
                            PurchLine.SetFilter("Expected Receipt Date", '%1..%2', Today, DateFilterTemp); //Look for upcoming shipments
                            if PurchLine.FindSet then
                                ThisFieldText := Format(PurchLine."Expected Receipt Date")
                            else
                                if CatalogHeaderT."For QOH Less than Low Limit" = CatalogHeaderT."for qoh less than low limit"::"Skip Unless Expected"
                             then
                                    SkipRec := true; //Skip unless a Receipt of Goods Expected if "Skip Unless Expected"
                        end;
                    end;
            end;//End CASE
        end;//End Inventory < Low Limit

        if DecTemp > CatalogHeaderT."QOH Hi Limit" then begin
            case CatalogHeaderT."For QOH More than Hi Limit" of
                CatalogHeaderT."for qoh more than hi limit"::"Append Plus Sign":
                    begin
                        ThisFieldText := Format(CatalogHeaderT."QOH Hi Limit") + '+';
                    end;
                CatalogHeaderT."for qoh more than hi limit"::Call:
                    begin
                        ThisFieldText := 'Call';
                    end;
                CatalogHeaderT."for qoh more than hi limit"::"In Stock":
                    begin
                        ThisFieldText := 'In Stock';
                    end;
            end;//End CASE
        end;//End Inventory > Hi Limit

        Clear(ItemT."Date Filter"); //Release any Date Filter

        //dummy := CONFIRM('Exiting with QOH = %1',TRUE,ThisFieldText);
    end;


    procedure ScrubCommas()
    var
        i: Integer;
    begin
        //If Field Delimiter is Comma, REMOVE Commas from Numeric Values

        if CatalogHeaderT."Field Separator" = CatalogHeaderT."field separator"::Comma then begin
            ScrubInString := ThisFieldText;
            ScrubOutString := '';
            if (CatalogFieldsT."Field Type" <> 'Text') and (CatalogFieldsT."Field Type" <> 'Code') then begin
                i := StrPos(ScrubInString, ',');
                while i > 0 do begin
                    ScrubOutString := ScrubOutString + CopyStr(ScrubInString, 1, i - 1);
                    ScrubInString := CopyStr(ScrubInString, i + 1);
                    i := StrPos(ScrubInString, ',');
                end;
                ScrubOutString := ScrubOutString + ScrubInString;
                ThisFieldText := ScrubOutString;
            end;
        end;
    end;


    procedure StringSubstitution(StringTemp: Text[1024]): Text[1024]
    begin
        //Subsitute Customer Name for %1, and TODAY for %2 (both are treated as kind of 'Constants' in this func)
        //Mainly used to allow user to Include Company and Date in Email Subject and Body text

        exit(StrSubstNo(StringTemp, CatalogHeaderT.Name, Format(Today))); //%1 is Customer Name, %2 is Current Date
    end;


    procedure MakeXMLData(InputString: Text[250]): Text[250]
    var
        Length: Integer;
        CurrPos: Integer;
        WorkString: Text[250];
        ThisChar: Char;
        AscVal: Integer;
        i: Integer;
        Glyph: Text[10];
    begin
        // Make sure illegal chars not in Generic XML data

        Length := StrLen(InputString);
        CurrPos := 1;
        WorkString := '';

        while CurrPos <= Length do begin //Will skip completely if Length = 0
            Evaluate(ThisChar, CopyStr(InputString, CurrPos, 1));
            AscVal := ThisChar;

            case ThisChar of
                '&':
                    WorkString := WorkString + '&amp;';
                '<':
                    WorkString := WorkString + '&lt;';
                '>':
                    WorkString := WorkString + '&gt;';
                '''':
                    WorkString := WorkString + '&apos;';
                '"':
                    WorkString := WorkString + '&quot;';
                else
                    if (AscVal > 126) then begin
                        WorkString := WorkString + '&#' + Format(AscVal) + ';'; //Replace with 'escaped' char
                    end else
                        WorkString := WorkString + Format(ThisChar); //Else just copy the char into the string
            end; //End CASE

            //IF ((AscVal = 60) OR (AscVal = 38) OR (AscVal > 126)) THEN BEGIN
            // WorkString := WorkString + '&#' + FORMAT(AscVal) + ';'; //Replace with 'escaped' char
            //END ELSE
            //  WorkString := WorkString + FORMAT(ThisChar); //Else just copy the char into the string
            CurrPos := CurrPos + 1; //Next Char in String...
        end;
        exit(WorkString);
    end;


    procedure SetDelimiter(SendCopy: Boolean)
    var
        SeparatorSelection: Integer;
    begin
        //Sets the Field-Separator for Flat-File Export (Only). Also sets CR and Double-Quote Chars for all Export File Types

        //IC6.4 Added the SendCopy Parameter to allow for different Delims for Main and Copy Catalog

        //IC6.4 Start - Choose which Separator Set to Use
        if not SendCopy then
            SeparatorSelection := CatalogHeaderT."Field Separator"
        else
            SeparatorSelection := CatalogHeaderT."CC Field Separator";

        //IF(CatalogHeaderT."Field Separator" = CatalogHeaderT."Field Separator"::Tab) THEN
        //  Delimiter := 9; //Tab
        //IF(CatalogHeaderT."Field Separator" = CatalogHeaderT."Field Separator"::Comma) THEN
        //  Delimiter := 44; //Comma
        //IF(CatalogHeaderT."Field Separator" = CatalogHeaderT."Field Separator"::Pipe) THEN
        //  Delimiter := 124; //Pipe (Vertical Bar)

        if (SeparatorSelection = CatalogHeaderT."field separator"::Tab) then
            Delimiter := 9; //Tab
        if (SeparatorSelection = CatalogHeaderT."field separator"::Comma) then
            Delimiter := 44; //Comma
        if (SeparatorSelection = CatalogHeaderT."field separator"::Pipe) then
            Delimiter := 124; //Pipe (Vertical Bar)
        //IC6.4 Finish

        //These are used in many places for all Export types
        CR := 13; //Carriage Return
        QUOTE := 34; //Double-Quote
    end;


    procedure FormatDecimal(InputNum: Decimal; Decimals: Integer): Text[80]
    var
        WorkString: Text[80];
        DecLoc: Integer;
        i: Integer;
        PadLen: Integer;
    begin
        //Essentially, this outputs a "Currency"-formatted String

        WorkString := Format(ROUND(InputNum, 0.01)); //This line is a cheat to make this work easily for "currencies"

        DecLoc := StrPos(WorkString, '.');
        PadLen := StrLen(WorkString) - DecLoc;
        PadLen := Decimals - PadLen;
        if DecLoc = 0 then begin
            WorkString := WorkString + '.';
            PadLen := Decimals; //You can actually specify more or less than 2 decimal places
        end;

        while PadLen > 0 do begin
            WorkString := WorkString + '0';
            PadLen := PadLen - 1;
        end;

        exit(WorkString);//Exit with a FORMATTED string
    end;
    */
}
