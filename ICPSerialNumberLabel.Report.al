report 50129 ICPSerialNumberLabel
{
    RDLCLayout = './Layouts/ICPSerialNumberLabel.rdl';
    DefaultLayout = RDLC;

    dataset
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            DataItemTableView = sorting("Source No.", "Order No.", "Order Type", "Item No.", "Serial No.");
            RequestFilterFields = "Order No.", "Order Type", "Item No.";

            column(ItemNo; "Item No.")
            {
            }
            column(SerialNumber; "Serial No.")
            {
            }
            COLUMN(Order_No_; "Order No.")
            {
            }
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
}
