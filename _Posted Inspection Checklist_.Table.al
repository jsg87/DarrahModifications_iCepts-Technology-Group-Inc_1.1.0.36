Table 50003 "Posted Inspection Checklist"
{
    // DE62 AUG 23 2016 Jane Feger.  Added code to send notification if needed.
    Caption = 'Posted Inspection Checklist';
    DrillDownPageID = "Pstd. Inspection List";
    LookupPageID = "Pstd. Inspection List";

    fields
    {
        field(10; "Document No."; Code[20])
        {
            Editable = true;
            NotBlank = true;
        }
        field(15; "Document Line No."; Integer)
        {
            Editable = true;
        }
        field(25; Received; Option)
        {
            Editable = true;
            OptionCaption = ' ,Pallets,Boxes,Crates,Loose';
            OptionMembers = " ", Pallets, Boxes, Crates, Loose;
        }
        field(30; "Shipping Container"; Option)
        {
            Editable = true;
            OptionCaption = ' ,Good (No Visible Damage),Fair (Cosmetic Damage Only),Poor (Damaged)';
            OptionMembers = " ", "Good (No Visible Damage)", "Fair (Cosmetic Damage Only)", "Poor (Damaged)";
        }
        field(35; "Part Packaging"; Option)
        {
            Editable = true;
            OptionCaption = ' ,Good (No Visible Damage),Fair (Cosmetic Damage Only),Poor (Damaged)';
            OptionMembers = " ", "Good (No Visible Damage)", "Fair (Cosmetic Damage Only)", "Poor (Damaged)";
        }
        field(40; "Packing List Provided"; Boolean)
        {
            Editable = true;
        }
        field(45; "Part No. Accurate"; Boolean)
        {
            Editable = true;
        }
        field(50; "Quantity Accurate"; Boolean)
        {
            Editable = true;
        }
        field(55; "PO No. Listed"; Boolean)
        {
            Editable = true;
        }
        field(60; "Visual Inspection"; Code[50]) //02.23.24dxd code was20
        {
            Editable = true;
            TableRelation = User."User Name"; //02.23.24 add username
            ValidateTableRelation = false; //02.23.24
        /* removed onlookup 02.23.24

            trigger OnLookup()
            begin
                //BCUpgrade DRS   LoginMgt.LookupUserID("Visual Inspection");
            end;
            */
        //02.23.23 
        }
        field(65; "Dimensional Inspection"; Code[50]) //02.23.24 code was20
        {
            Editable = true;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        /* removedONlookup dxd

            trigger OnLookup()
            begin
                //BCUpgrade DRS   LoginMgt.LookupUserID("Dimensional Inspection");
            end;
            */
        //removed Onlookup dxd
        }
        field(70; Disposition; Option)
        {
            OptionCaption = ' ,Accepted With No Variance,Accepted with Variance (Explain Below),Returned for Rework (Explain Below),Rejected (Explain Below)';
            OptionMembers = " ", "Accepted With No Variance", "Accepted with Variance (Explain Below)", "Returned for Rework (Explain Below)", "Rejected (Explain Below)";

            trigger OnValidate()
            begin
                //DE62 START
                if Disposition <> xRec.Disposition then if(Disposition = Disposition::"Returned for Rework (Explain Below)") or (Disposition = Disposition::"Rejected (Explain Below)")then begin
                        InvtSetup.Get;
                        if(InvtSetup."Quality Assurance Location" <> '') and (InvtSetup."Quality Assurance Mgr." <> '') and ISSERVICETIER then begin
                            NewRecordRef.Open(50003);
                            NewRecordRef.GetTable(Rec);
                            //BCUpgrade DRS
                            /*   RecordLinkMgt.CreateNofityEntry(NewRecordRef,
                                    'dynamicsnav://///runpage?page=50019&bookmark=' + Format(NewRecordRef.RecordId, 0, 10) + '&mode=Edit',
                             StrSubstNo(DE13Text001, "Document No.", "Item No."),
                                    StrSubstNo(DE13Text002, "Item No.", 0, "Document No.", InvtSetup."Quality Assurance Location"),
                                    true,
                                    InvtSetup."Quality Assurance Mgr."); */
                            NewRecordRef.Close;
                        end;
                    end;
            //DE62 FINISH
            end;
        }
        field(75; Details; Text[250])
        {
        }
        field(80; "Approval of Disposition"; Code[50]) //dxd code was 20
        {
            Caption = 'Approval of Disposition';
            Editable = true;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        /* Removed on Lookup dxd

            trigger OnLookup()
            begin
                //BCUpgrade DRS  LoginMgt.LookupUserID("Approval of Disposition");
            end;
            */
        //remove Onlookup dxd 
        }
        field(85; "Order No."; Code[20])
        {
            Editable = true;
        }
        field(90; "Item No."; Code[20])
        {
            Editable = true;
            TableRelation = Item;
        }
        field(95; "Vendor No."; Code[20])
        {
            Editable = true;
            TableRelation = Vendor;
        }
        field(96; "QA Notification"; Code[50]) //dxd codewas20
        {
            Editable = true;
            TableRelation = User."User Name"; //02.23.24 dxd add username
            ValidateTableRelation = false; //02.23.24 add
        /* dxd removeOnlookup

            trigger OnLookup()
            begin
                //BCUpgrade DRS  LoginMgt.LookupUserID("QA Notification");
            end;
            */
        //dxd remove Onlookup 02.23.24
        }
        field(97; "Posting Date"; Date)
        {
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
    var LoginMgt: Codeunit "User Management";
    "--DE13--": Integer;
    InspectChecklist: Record "Inspection Checklist";
    PstdInspectChecklist: Record "Posted Inspection Checklist";
    NewRecordRef: RecordRef;
    RecordLinkMgt: Codeunit "Record Link Management";
    InvtSetup: Record "Inventory Setup";
    DE13Text001: label 'Pstd. Inspection Checklist %1, Part No. %2';
    DE13Text002: label 'A Receipt of Part # %1, Quantity %2 on Purch. Receipt No.  %3 is being sent to Location %4 - damaged goods';
}
