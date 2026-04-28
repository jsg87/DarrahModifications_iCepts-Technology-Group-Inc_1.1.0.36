TableExtension 50139 ICPJob extends Job
{
    fields
    {
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; "Shipment Date"; Date)
        {
            Description = 'DE';
        }
        field(50002; "Requested Delivery Date"; Date)
        {
            Caption = 'Requested Delivery Date';
        }
        field(50003; "Promised Delivery Date"; Date)
        {
            Caption = 'Promised Delivery Date';
        }
        field(50004; "Planned Shipment Date"; Date)
        {
            Caption = 'Planned Shipment Date';
        }
        field(50005; "Planned Delivery Date"; Date)
        {
            Caption = 'Planned Delivery Date';
        }
    }
    keys
    {
        // Unsupported feature: Key containing base fields
        // key(Key3;"Job Type","Job Project No.",Status,"Location Code","Variant Code","Starting Date")
        // {
        // SumIndexFields = "Job Qty Ordered","Job Qty Remaining";
        // }
        // Unsupported feature: Key containing base fields
        // key(Key4;"Is Master Job","Bill-to Customer No.",Status)
        // {
        // }
        // Unsupported feature: Key containing base fields
        // key(Key5;"Starting Date")
        // {
        // }
        key(Key6; "Shipment Date")
        {
        }
    // Unsupported feature: Key containing base fields
    // key(Key7;"Master Sort No.","Master Job No.","No.",Status)
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key10;Status,"Is Master Job","Starting Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key11;Status,"Is Master Job","Ending Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key12;"Is Master Job","Master Job No.",Status,Blocked)
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key13;"Parent Job No.","Parent Budget Line No.",Status)
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key14;"Job Type","Job Project No.",Status,"Location Code","Variant Code","Ending Date")
    // {
    // SumIndexFields = "Job Qty Ordered","Job Qty Remaining";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key15;Status,"Job Project No.","Job Type","Ending Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key17;"Job Type","Job Project No.",Status,"Location Code","Ending Date")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key19;"Person Responsible")
    // {
    // SumIndexFields = "Contract Amount (LCY)";
    // }
    // Unsupported feature: Key containing base fields
    // key(Key20;"Master Sort No.","Master Job No.",Blocked,"No.","Contract Amount (LCY)","Person Responsible","Bill-to Customer No.","Global Dimension 1 Code","Global Dimension 2 Code")
    // {
    // }
    // Unsupported feature: Key containing base fields
    // key(Key21;"Is Master Job",Status,"Master Sort No.","Master Job No.","No.")
    // {
    // }
    }
    procedure UpdateSerialNos(Job: Record Job; QtyOrdered: Decimal; ProjectNo: Code[20])
    var
        JobSerialNos: Record "Job Serial Nos.";
        Item: Record Item;
        SerialNoCount: Integer;
        i: Integer;
        NoSeriesMgmt: Codeunit "No. Series";
        QtyToDelete: Integer;
    begin
        //DE28 START
        if not Job.Get(Job."No.")then exit;
        //BCUpgrade DRS     Job.CalcFields("Job Qty Produced");
        Item.Reset;
        if not Item.Get(ProjectNo)then exit;
        JobSerialNos.LockTable; //DE28.1
        JobSerialNos.SetRange("Job No.", Job."No.");
        JobSerialNos.SetRange("Item No.", Item."No.");
        JobSerialNos.SetRange(Posted, false);
        SerialNoCount:=JobSerialNos.Count;
    /* BCUpgrade DRS   
             if SerialNoCount < (QtyOrdered - Job."Job Qty Produced") then begin
                  for i := (SerialNoCount + 1) to (QtyOrdered - Job."Job Qty Produced") do begin
                      JobSerialNos.Init;
                      JobSerialNos."Job No." := Job."No.";
                      JobSerialNos."Serial No." := NoSeriesMgmt.GetNextNo(Item."Serial Nos.", WorkDate, true);
                      JobSerialNos."Item No." := Item."No.";
                      JobSerialNos.Description := Item.Description;
                      JobSerialNos.Insert;
                  end;
              end else begin  //SerialNoCount > QtyOrdered
                  QtyToDelete := SerialNoCount - (QtyOrdered - Job."Job Qty Produced");
                  JobSerialNos.SetRange("Serial No. Allocated", false);
                  JobSerialNos.SetRange(Posted, false);
                  SerialNoCount := JobSerialNos.Count;
                  if QtyToDelete > SerialNoCount then
                      Error(DE28Text001);
                  i := 0;
                  if JobSerialNos.FindSet then
                      repeat
                          JobSerialNos.Delete(true);
                          i := i + 1;
                      until (JobSerialNos.Next = 0) or (i = QtyToDelete);

        end; */
    //DE28 FINISH
    end;
    var DE28Text001: label 'Serial Numbers have already been allocated for deleted quantity - deallocate the Quantity and try again';
}
