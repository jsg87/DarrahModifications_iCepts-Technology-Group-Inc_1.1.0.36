Table 50000 "Inspection Checklist"
{
    // DE35 Oct 29 2012 Jane Feger - Added code to lookup Users marked as Inspectors only
    //                               Added new Field, Is Complete
    LookupPageID = "Inspection Checklist";

    fields
    {
        field(10; "Document No."; Code[20])
        {
            NotBlank = true;
        }
        field(15; "Document Line No."; Integer)
        {
        }
        field(25; Received; Option)
        {
            OptionCaption = ' ,Pallets,Boxes,Crates,Loose';
            OptionMembers = " ", Pallets, Boxes, Crates, Loose;
        }
        field(30; "Shipping Container"; Option)
        {
            OptionCaption = ' ,Good (No Visible Damage),Fair (Cosmetic Damage Only),Poor (Damaged)';
            OptionMembers = " ", "Good (No Visible Damage)", "Fair (Cosmetic Damage Only)", "Poor (Damaged)";
        }
        field(35; "Part Packaging"; Option)
        {
            OptionCaption = ' ,Good (No Visible Damage),Fair (Cosmetic Damage Only),Poor (Damaged)';
            OptionMembers = " ", "Good (No Visible Damage)", "Fair (Cosmetic Damage Only)", "Poor (Damaged)";
        }
        field(40; "Packing List Provided"; Boolean)
        {
        }
        field(45; "Part No. Accurate"; Boolean)
        {
        }
        field(50; "Quantity Accurate"; Boolean)
        {
        }
        field(55; "PO No. Listed"; Boolean)
        {
        }
        field(60; "Visual Inspection"; Code[50]) //02.23.24 dxd code was 20
        {
            Caption = 'Visual Inspection';
            //Editable = true;  //02.22.24dxd
            TableRelation = User."User Name";
            ValidateTableRelation = false; //02.23.24dxd
        /*
            trigger OnLookup()
            begin
                //LoginMgt.LookupUserID("Visual Inspection"); DE35
                //BCUpgrade DRS    LoginMgt.LookupInspectorID("Visual Inspection");  //DE35 Added
            end;
            */
        //removed 02.23.24
        }
        field(65; "Dimensional Inspection"; Code[50]) //code was 20
        {
            Caption = 'Dimensional Inspection'; //02.22.24
            TableRelation = User."User Name"; //02.22.24 add user name
            ValidateTableRelation = false; //02.23.24 add dxd
        /*
            trigger OnLookup()
            begin
                //LoginMgt.LookupUserID("Dimensional Inspection");  DE35
                //BCUpgrade DRS    LoginMgt.LookupInspectorID("Dimensional Inspection");  //DE35 Added
            end;
            */
        //removed Onlookup02.23.24
        }
        field(70; Disposition; Option)
        {
            OptionCaption = ' ,Accepted With No Variance,Accepted with Variance (Explain Below),Returned for Rework (Explain Below),Rejected (Explain Below)';
            OptionMembers = " ", "Accepted With No Variance", "Accepted with Variance (Explain Below)", "Returned for Rework (Explain Below)", "Rejected (Explain Below)";
        }
        field(75; Details; Text[250])
        {
        }
        field(80; "Approval of Disposition"; code[50]) // was Code[20])
        {
            //TableRelation = User;//
            Caption = 'Approval of Disposition';
            //Editable = true;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        /*
                trigger OnLookup()
                begin
                    //LoginMgt.LookupUserID("Approval of Disposition");  DE35
                    //BCUpgrade DRS   LoginMgt.LookupInspectorID("Approval of Disposition");  //DE35 Added
                end;
            */
        }
        field(90; "Item No."; Code[20])
        {
            Editable = false;
            TableRelation = Item;
        }
        field(95; "Vendor No."; Code[20])
        {
            Editable = false;
            TableRelation = Vendor;
        }
        field(96; "QA Notification"; Code[20])
        {
            TableRelation = User;

            trigger OnLookup()
            begin
            //LoginMgt.LookupUserID("QA Notification");  DE35
            //BCUpgrade DRS  LoginMgt.LookupInspectorID("QA Notification");    //DE35 Added
            end;
        }
        field(98; "Is Complete"; Boolean)
        {
            Description = 'DE35';
        }
        field(100; "Picture 1"; Blob)
        {
            SubType = Bitmap;
        }
        field(101; "Picture 2"; Blob)
        {
            SubType = Bitmap;
        }
        field(102; "Picture 3"; Blob)
        {
            SubType = Bitmap;
        }
        field(103; "Picture 4"; Blob)
        {
            SubType = Bitmap;
        }
        field(104; "1st Article"; Boolean)
        {
            Description = '1st Article';
        }
    }
    keys
    {
        key(Key1; "Document No.", "Document Line No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
    trigger OnInsert()
    begin
        PurchLine.SetRange("Document No.", "Document No.");
        PurchLine.SetRange("Document Type", PurchLine."document type"::Order);
        PurchLine.SetRange("Line No.", "Document Line No.");
        if PurchLine.FindFirst then begin
            "Item No.":=PurchLine."No.";
            "Vendor No.":=PurchLine."Buy-from Vendor No.";
        end;
    end;
    var PurchLine: Record "Purchase Line";
    DEText001: label 'Please enter at least two characters';
    LoginMgt: Codeunit "User Management";
}
