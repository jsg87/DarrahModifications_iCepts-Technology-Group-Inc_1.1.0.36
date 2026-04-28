table 50020 ITGWireTransferInformationPSI
{
    /*
    iCepts WRW 10/28/24 - RFM10498 Proforma Sales Invoice
    */
    Caption = 'Wire Transfer Information - PSI';
    DrillDownPageID = "Wire Transfer Information PSI";
    LookupPageID = "Wire Transfer Information PSI";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Bank Name Description"; Text[100])
        {
            Caption = 'Bank Name Description';
        }
        field(3; "Bank Address Description"; Text[100])
        {
            Caption = 'Bank Address Description';
        }
        field(4; "Swift Code"; Text[30])
        {
            Caption = 'Swift Code';
        }
        field(5; "Account Name"; Text[100])
        {
            Caption = 'Account Name';
        }
        field(6; "ABA / Routing No."; Text[30])
        {
            Caption = 'ABA/Routing No.';
        }
        field(7; "Account No."; Text[30])
        {
            Caption = 'Account No.';
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
