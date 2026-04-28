Report 50116 "PO Receipt Line Edit Temp"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/PO Receipt Line Edit Temp.rdlc';
    Permissions = TableData "Purch. Rcpt. Line"=rimd;

    dataset
    {
        dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
        {
            RequestFilterFields = "Document No.", "Order No.", "No.";

            column(ReportForNavId_1000000000;1000000000)
            {
            }
            trigger OnAfterGetRecord()
            begin
                Message('Order1 %1 doc%2 no %3 ', "Purch. Rcpt. Line"."Order No.", "Purch. Rcpt. Line"."Document No.", "Purch. Rcpt. Line"."No.");
                if "Purch. Rcpt. Line"."Gen. Prod. Posting Group" = '' then begin
                    "Purch. Rcpt. Line"."Gen. Prod. Posting Group":='LM';
                    "Purch. Rcpt. Line".Modify;
                end end;
        }
    }
    requestpage
    {
        layout
        {
        }
        actions
        {
        }
    }
    labels
    {
    }
}
