Table 50007 "Catalog Header"
{
    fields
    {
        field(1; "Reference No."; Code[30])
        {
            TableRelation = if("Table Name"=const('Customer'))Customer."No."
            else if("Table Name"=const('Vendor'))Vendor."No.";

            trigger OnValidate()
            var
                CustomerT: Record Customer;
                VendorT: Record Vendor;
            begin
                if "Table Name" = 'Customer' then begin
                    CustomerT.Get("Reference No.");
                    Name:=CustomerT.Name;
                end;
                if "Table Name" = 'Vendor' then begin
                    VendorT.Get("Reference No.");
                    Name:=VendorT.Name;
                end;
            end;
        }
        field(2; "Table Name"; Text[30])
        {
            Caption = 'No.';

            trigger OnLookup()
            var
                ObjectT: record AllObjWithCaption;
            begin
                ObjectT.SetFilter("Object Type", '=%1', ObjectT."Object Type"::Table);
                ObjectT.SetFilter("Object Name", '%1|%2', 'Vendor', 'Customer');
                if Page.RunModal(Page::"Table Objects", ObjectT) = Action::LookupOK then "Table Name":=ObjectT."Object Name";
                TableID:=ObjectT."Object ID";
            end;
        }
        field(5; TableID; Integer)
        {
        }
        field(10; Name; Text[50])
        {
        }
        field(70200; "Export Catalog"; Boolean)
        {
        }
        field(70201; "Export a Copy"; Boolean)
        {
            Description = 'IC6.4';
        }
        field(70210; "Export File Type"; Option)
        {
            OptionMembers = Text, XML, Excel;
        }
        field(70211; "CC  Export File Type"; Option)
        {
            Description = 'IC6.4';
            OptionMembers = Text, XML, Excel;
        }
        field(70220; "Job Queue Name"; Text[80])
        {
            TableRelation = "Job Queue Entry"."Job Name";
        }
        field(70230; "Export Method"; Option)
        {
            OptionMembers = Email, ftp, File;
        }
        field(70240; "Export Destination"; Text[250])
        {
        }
        field(70241; "CC Email Addresses"; Text[250])
        {
            Description = 'IC6.4';
        }
        field(70250; "FTP Destination Username"; Text[250])
        {
        }
        field(70260; "FTP Destination Password"; Text[80])
        {
        }
        field(70270; "Email Subject"; Text[80])
        {
        }
        field(70271; "CC Email Subject"; Text[80])
        {
            Description = 'IC6.4';
        }
        field(70280; "Email Body"; Text[250])
        {
        }
        field(70285; "Field Separator"; Option)
        {
            OptionMembers = Tab, Comma, Pipe;
        }
        field(70286; "CC Field Separator"; Option)
        {
            Description = 'IC6.4';
            OptionMembers = Tab, Comma, Pipe;
        }
        field(70290; "Include Headers"; Boolean)
        {
        }
        field(70300; "FTP Destination Directory"; Text[250])
        {
        }
        field(70310; "Qty. On Hand Calc Method"; Option)
        {
            OptionMembers = Normal, "Subtract SO Qtys", "Add PO Qtys", Both, "Subtract Qtys on SOs and Planning Lines";
        }
        field(70315; "QOH SO-PO Date Range"; Text[80])
        {
            Description = 'Used with Qty. On Hand Calc Method';
        }
        field(70320; "QOH Low Limit"; Integer)
        {
        }
        field(70330; "For QOH Less than Low Limit"; Option)
        {
            OptionMembers = "Don't Change", "Use Zero Qty", "Use Low Stock Text", , , "Skip This Item", "Expect Date", "Skip Unless Expected";
        }
        field(70335; "Low Stock Msg"; Text[16])
        {
        }
        field(70340; "QOH Hi Limit"; Integer)
        {
        }
        field(70350; "For QOH More than Hi Limit"; Option)
        {
            OptionMembers = "Don't Change", "Append Plus Sign", Call, "In Stock";
        }
    }
    keys
    {
        key(Key1; "Reference No.", "Table Name")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Reference No.", "Table Name")
        {
        }
    }
}
