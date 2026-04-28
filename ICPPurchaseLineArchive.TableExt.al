TableExtension 50175 ICPPurchaseLineArchive extends "Purchase Line Archive"
{
    fields
    {
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; Disposition; Code[10])
        {
            Description = 'DE11';
            TableRelation = "Return Attributes".Code where("Item Attribute"=const(Disposition));
        }
        field(50002; "Inspection Checklist"; Code[20])
        {
            CalcFormula = lookup("Inspection Checklist"."Document No." where("Document No."=field("Document No."), "Document Line No."=field("Line No.")));
            Description = 'DE13 Flow field';
            Editable = false;
            FieldClass = FlowField;
        }
        modify("FA Posting Type")
        {
        OptionCaption = ' ,Acquisition Cost,Maintenance';
        }
        modify("Maintenance Code")
        {
        Caption = 'Maintenance Code';
        }
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        modify("Unit of Measure")
        {
        Caption = 'Unit of Measure (Cross Ref.)';
        }
        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".
        //Unsupported feature: Property Insertion (Description) on ""Vendor Item No."(Field 70)".
        modify("Use Tax")
        {
        Caption = 'Use Tax';
        }
    }
}
