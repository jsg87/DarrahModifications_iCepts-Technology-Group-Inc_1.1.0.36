TableExtension 50181 ICPStockkeepingUnit extends "Stockkeeping Unit"
{
    fields
    {
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        //Unsupported feature: Property Modification (CalcFormula) on ""Qty. on Job Order"(Field 1001)".
        modify("Replenishment System")
        {
        OptionCaption = 'Purchase,Prod. Order,Transfer,Assembly,,,,Job';
        //Unsupported feature: Property Modification (OptionString) on ""Replenishment System"(Field 5419)".
        }
    }
}
