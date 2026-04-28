xmlport 50001 ITGFixBOMComponentsOverwritten
{
    /*
    iCepts WRW 02/11/25 - RFM10564 - Add Missing BOM Components overwritten during conversion
    */
    Caption = 'Correct BOM Components Overwritten';
    Direction = Import;
    FieldDelimiter = '<None>';
    FieldSeparator = '<TAB>';
    Format = VariableText;
    //FileName = 'FixBomComponentRecs.txt';
    UseRequestPage = false;
    Permissions = tabledata "BOM Component"=rm;

    schema
    {
    textelement(Root)
    {
    tableelement(Integer;
    Integer)
    {
    AutoSave = false;
    MinOccurs = Once;
    XmlName = 'IntegerTable';

    textelement(ParentItemNo)
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    textelement(LineNo)
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    textelement(xType)
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    textelement("No.")
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    textelement(Description)
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    textelement(UnitofMeasureCode)
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    textelement(QuantityPer)
    {
    MaxOccurs = Once;
    MinOccurs = Zero;
    }
    trigger OnAfterInitRecord()
    begin
        ParentItemNo:='';
        LineNo:='';
        xType:='';
        "No.":='';
        Description:='';
        UnitofMeasureCode:='';
        QuantityPer:='';
    end;
    trigger OnBeforeInsertRecord()
    var
        BomComponent: Record "Bom Component";
        BomDescription: Text[100];
        LastLineNo: Integer;
        iQuantityPer: Decimal;
    begin
        if ParentItemNo <> '' then ReadCounter+=1;
        BomComponent.Init();
        BomComponent.SetRange("Parent Item No.", ParentItemNo);
        if BomComponent.FindLast()then begin
            LastLineNo:=BomComponent."Line No.";
            Evaluate(iQuantityPer, QuantityPer);
            BomDescription:=BomComponent."BOM Description";
            BomComponent.Init();
            BomComponent.Setrange("Parent Item No.", ParentItemNo);
            BomComponent.SetRange("No.", "No.");
            BomComponent.SetRange("Unit of Measure Code", UnitofMeasureCode);
            BomComponent.SetFilter("Quantity per", '=%1', iQuantityPer);
            if not(BomComponent.FindFirst())then begin
                BomComponent."Parent Item No.":=ParentItemNo;
                BomComponent."Line No.":=LastLineNo + 10000;
                if xtype = 'Item' then BomComponent.type:=BomComponent.type::Item
                else if xtype = 'Resource' then BomComponent.type:=BomComponent.type::Resource
                    else
                        BomComponent.type:=BomComponent.type::" ";
                BomComponent."No.":="No.";
                BomComponent.Description:=Description;
                BomComponent."Unit of Measure Code":=UnitofMeasureCode;
                BomComponent."Quantity per":=iQuantityPer;
                BomComponent."BOM Description":=BomDescription;
                BomComponent."Resource Usage Type":=BomComponent."Resource Usage Type"::Direct;
                BomComponent.Insert();
                InsertCounter+=1;
            end;
        end;
    end;
    }
    }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    trigger OnInitXmlPort()
    begin
        Message('Beginning Correction process for Overwritten BOM Components');
    end;
    trigger OnPostXmlPort()
    begin
        Message(Text001Txt, ReadCounter, InsertCounter);
    end;
    var InsertCounter: Integer;
    ReadCounter: Integer;
    Text001Txt: Label '%1 records were Imported, %2 records were Inserted.', Comment = '%1 = #records Imported; %2 = #records Inserted';
}
