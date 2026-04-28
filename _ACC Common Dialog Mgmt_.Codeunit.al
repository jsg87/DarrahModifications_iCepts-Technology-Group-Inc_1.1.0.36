Codeunit 50099 "ACC Common Dialog Mgmt"
{
    trigger OnRun()
    begin
    end;
    var Text003: label 'Text Files (*.txt)|*.txt|All Files (*.*)|*.*';
    Text004: label 'Microsoft Excel Files (*.xl*)|*.xl*|All Files (*.*)|*.*';
    Text005: label 'Word Documents (*.doc)|*.doc|All Files (*.*)|*.*';
    Text006: label 'XML files (*.xml)|*.xml|All Files (*.*)|*.*';
    Text007: label 'HTM files (*.htm)|*.htm|All Files (*.*)|*.*';
    Text008: label 'XML Schema Files (*.xsd)|*.xsd|All Files (*.*)|*.*';
    Text009: label 'XSL Transform Files(*.xslt)|*.xslt|All Files (*.*)|*.*';
    procedure OpenFile(WindowTitle: Text[50]; DefaultFileName: Text[1024]; DefaultFileType: Option " ", Text, Excel, Word, Custom, Xml, Htm, Xsd, Xslt; FilterString: Text[250]; "Action": Option Open, Save): Text[260]var
        FileMgt: Codeunit "File Management";
        "Filter": Text[255];
        SelectedFile: Text;
    begin
        if DefaultFileType = Defaultfiletype::Custom then begin
            GetDefaultFileType(DefaultFileName, DefaultFileType);
            Filter:=FilterString;
        end
        else
            Filter:=GetFilterString(DefaultFileType);
        /*FileMgt.MaxFileSize := 2048;
        FileMgt.FileName := DefaultFileName;
        FileMgt.DialogTitle := WindowTitle;
        FileMgt.Filter := Filter;
        FileMgt.InitDir := DefaultFileName;
        
        IF Action = Action::Open THEN
          FileMgt.ShowOpen
        ELSE
          FileMgt.ShowSave;*/
        //drs 2/2/23 Upgrade  SelectedFile := FileMgt.OpenFileDialog(WindowTitle,Filter,'');
        exit(SelectedFile);
    end;
    procedure OpenFileWithName(DefaultFileName: Text[1024]): Text[260]var
        DefaultFileType: Option " ", Text, Excel, Word, Custom, Xml, Htm, Xsd, Xslt;
        FilterString: Text[250];
        "Action": Option Open, Save;
        FileMgt: Codeunit "File Management";
    begin
        GetDefaultFileType(DefaultFileName, DefaultFileType);
        if DefaultFileType = Defaultfiletype::Custom then FilterString:=Text003;
        exit('') //drs 02/02/23 BCUpgrade  FileMgt.OpenFileDialog('NAV File Browser', FilterString, ''));
    end;
    local procedure GetDefaultFileType(DefaultFileName: Text[1024]; var DefaultFileType: Option " ", Text, Excel, Word, Custom, Xml, Htm, Xsd, Xslt)
    begin
        case true of CheckFileNameForFileType(DefaultFileName, '.DOC'): DefaultFileType:=Defaultfiletype::Word;
        CheckFileNameForFileType(DefaultFileName, '.XLS'): DefaultFileType:=Defaultfiletype::Excel;
        CheckFileNameForFileType(DefaultFileName, '.TXT'): DefaultFileType:=Defaultfiletype::Custom;
        CheckFileNameForFileType(DefaultFileName, '.XML'): DefaultFileType:=Defaultfiletype::Xml;
        CheckFileNameForFileType(DefaultFileName, '.HTM'): DefaultFileType:=Defaultfiletype::Htm;
        CheckFileNameForFileType(DefaultFileName, '.XSD'): DefaultFileType:=Defaultfiletype::Xsd;
        CheckFileNameForFileType(DefaultFileName, '.XSLT'): DefaultFileType:=Defaultfiletype::Xslt;
        else
            DefaultFileType:=Defaultfiletype::Custom;
        end;
    end;
    local procedure CheckFileNameForFileType(DefaultFileName: Text[1024]; FileExtension: Text[5]): Boolean var
        Position: Integer;
    begin
        Position:=StrPos(UpperCase(DefaultFileName), FileExtension);
        exit((Position > 0) and (Position - 1 = StrLen(DefaultFileName) - StrLen(FileExtension)));
    end;
    procedure GetFilterString(FileType: Option " ", Text, Excel, Word, Custom, Xml, Htm, Xsd, Xslt): Text[255]begin
        case FileType of Filetype::Text: exit(Text003);
        Filetype::Excel: exit(Text004);
        Filetype::Word: exit(Text005);
        Filetype::Xml: exit(Text006);
        Filetype::Htm: exit(Text007);
        Filetype::Xsd: exit(Text008);
        Filetype::Xslt: exit(Text009);
        Filetype::Custom: exit('');
        end;
    end;
}
