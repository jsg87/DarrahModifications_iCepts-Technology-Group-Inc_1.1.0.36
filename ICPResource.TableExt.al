TableExtension 50138 ICPResource extends Resource
{
    fields
    {
        //Unsupported feature: Property Insertion (Description) on "Name(Field 3)".
        //Unsupported feature: Property Insertion (Description) on ""Name 2"(Field 5)".
        //Unsupported feature: Property Modification (CalcFormula) on ""Qty. on Order (Job)"(Field 42)".
        field(50006; "User Id on Insert"; Code[20])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50007; "Inventory Posting Group"; Code[10])
        {
            Caption = 'Inventory Posting Group';
            TableRelation = "Inventory Posting Group";
        }
    }
    keys
    {
    }
//BCUPgrade DRS - do not know how to implment
//Unsupported feature: Code Modification on "OnDelete".
//trigger OnDelete()
//>>>> ORIGINAL CODE:
//begin
/*
    CheckJobPlanningLine;

    MoveEntries.MoveResEntries(Rec);

    ResCapacityEntry.SETCURRENTKEY("Resource No.");
    ResCapacityEntry.SETRANGE("Resource No.","No.");
    ResCapacityEntry.DELETEALL;

    ResCost.SETRANGE(Type,ResCost.Type::Resource);
    ResCost.SETRANGE(Code,"No.");
    ResCost.DELETEALL;

    ResPrice.SETRANGE(Type,ResPrice.Type::Resource);
    ResPrice.SETRANGE(Code,"No.");
    ResPrice.DELETEALL;

    CommentLine.SETRANGE("Table Name",CommentLine."Table Name"::Resource);
    CommentLine.SETRANGE("No.","No.");
    CommentLine.DELETEALL;

    ExtTextHeader.SETRANGE("Table Name",ExtTextHeader."Table Name"::Resource);
    ExtTextHeader.SETRANGE("No.","No.");
    ExtTextHeader.DELETEALL(TRUE);

    ResSkill.RESET;
    ResSkill.SETRANGE(Type,ResSkill.Type::Resource);
    ResSkill.SETRANGE("No.","No.");
    ResSkill.DELETEALL;

    ResLoc.RESET;
    ResLoc.SETCURRENTKEY("Resource No.","Starting Date");
    ResLoc.SETRANGE("Resource No.","No.");
    ResLoc.DELETEALL;

    ResServZone.RESET;
    ResServZone.SETRANGE("Resource No.","No.");
    ResServZone.DELETEALL;

    ResUnitMeasure.RESET;
    ResUnitMeasure.SETRANGE("Resource No.","No.");
    ResUnitMeasure.DELETEALL;

    SalesOrderLine.SETCURRENTKEY(Type,"No.");
    SalesOrderLine.SETRANGE(Type,SalesOrderLine.Type::Resource);
    SalesOrderLine.SETRANGE("No.","No.");
    IF SalesOrderLine.FINDFIRST THEN
      ERROR(SalesDocumentExistsErr,"No.",SalesOrderLine."Document Type");

    IF ExistUnprocessedTimeSheets THEN
      ERROR(Text006,TABLECAPTION,"No.");

    DimMgt.DeleteDefaultDim(DATABASE::Resource,"No.");
    */
//end;
//>>>> MODIFIED CODE:
//begin
/*
    //CheckJobPlanningLine;

    //MoveEntries.MoveResEntries(Rec);

    //ResCapacityEntry.SETCURRENTKEY("Resource No.");
    //ResCapacityEntry.SETRANGE("Resource No.","No.");
    //ResCapacityEntry.DELETEALL;

    //ResCost.SETRANGE(Type,ResCost.Type::Resource);
    //ResCost.SETRANGE(Code,"No.");
    //ResCost.DELETEALL;

    //ResPrice.SETRANGE(Type,ResPrice.Type::Resource);
    //ResPrice.SETRANGE(Code,"No.");
    //ResPrice.DELETEALL;

    //CommentLine.SETRANGE("Table Name",CommentLine."Table Name"::Resource);
    //CommentLine.SETRANGE("No.","No.");
    //CommentLine.DELETEALL;

    //ExtTextHeader.SETRANGE("Table Name",ExtTextHeader."Table Name"::Resource);
    //ExtTextHeader.SETRANGE("No.","No.");
    //ExtTextHeader.DELETEALL(TRUE);

    //ResSkill.RESET;
    //ResSkill.SETRANGE(Type,ResSkill.Type::Resource);
    //ResSkill.SETRANGE("No.","No.");
    //ResSkill.DELETEALL;

    //ResLoc.RESET;
    //ResLoc.SETCURRENTKEY("Resource No.","Starting Date");
    //ResLoc.SETRANGE("Resource No.","No.");
    //ResLoc.DELETEALL;

    //ResServZone.RESET;
    //ResServZone.SETRANGE("Resource No.","No.");
    //ResServZone.DELETEALL;

    //ResUnitMeasure.RESET;
    //ResUnitMeasure.SETRANGE("Resource No.","No.");
    //ResUnitMeasure.DELETEALL;

    //SalesOrderLine.SETCURRENTKEY(Type,"No.");
    //SalesOrderLine.SETRANGE(Type,SalesOrderLine.Type::Resource);
    //SalesOrderLine.SETRANGE("No.","No.");
    //IF SalesOrderLine.FINDFIRST THEN
    //  ERROR(SalesDocumentExistsErr,"No.",SalesOrderLine."Document Type");

    //IF ExistUnprocessedTimeSheets THEN
    //  ERROR(Text006,TABLECAPTION,"No.");

    //DimMgt.DeleteDefaultDim(DATABASE::Resource,"No.");
    */
//end;
}
