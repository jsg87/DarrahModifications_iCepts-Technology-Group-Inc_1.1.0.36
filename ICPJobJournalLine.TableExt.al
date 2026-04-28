TableExtension 50145 ICPJobJournalLine extends "Job Journal Line"
{
    fields
    {
        field(50000; "Serial No. Item"; Boolean)
        {
            Editable = true;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Type = Type::Item then begin
                    if "Serial No. Item" <> xRec."Serial No. Item" then begin
                        if "Serial No. Item" = false then begin
                            if Item.Get("No.")then begin
                                Item.Validate("Item Tracking Code", ''); // validate will check for item ledger entries
                                Item.Validate("Serial Nos.", '');
                                Item.Modify;
                            end;
                        end;
                    end;
                end;
            end;
        }
        field(50001; "Parent Item No."; Code[20])
        {
            TableRelation = Item;
        }
        /* BCUpgrade DRS - JM61000 field
         modify("Job No.")
          {
              TableRelation = Job where("Is Master Job" = const(false),
                                        Status = const(Open));
          }
          modify("Entry Type")
          {
              OptionCaption = 'Usage,Sale,Production';

              //Unsupported feature: Property Modification (OptionString) on ""Entry Type"(Field 61)".

          } 
        */
        modify("Job Task No.")
        {
        TableRelation = "Job Task"."Job Task No." where("Job No."=field("Job No."), "Job Task Type"=filter(Posting));
        }
    }
    keys
    {
    // Unsupported feature: Key containing base fields
    // key(Key2;"Journal Template Name","Journal Batch Name",Type,"No.","Unit of Measure Code","Work Type Code","Posting Date")
    // {
    // SumIndexFields = Quantity;
    // }
    // Unsupported feature: Key containing base fields
    // key(Key3;"Journal Template Name","Journal Batch Name",Type,"No.","Job No.")
    // {
    // }
    }
}
