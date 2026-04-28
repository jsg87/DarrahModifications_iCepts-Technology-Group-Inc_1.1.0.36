report 50130 ICPSerialNumberTrackLabel
{
    RDLCLayout = './Layouts/ICPSerialNumberTrackLabel.rdl';
    DefaultLayout = RDLC;

    dataset
    {
        dataitem(ReservationEntry; "Reservation Entry")
        {
            DataItemTableView = sorting("Source ID", "Source Type", "Source Subtype", "Item No.", "Serial No.");
            RequestFilterFields = "Source ID", "Item No.";

            column(ItemNo; "Item No.")
            {
            }
            column(SerialNumber; ReservationEntry."Serial No.")
            {
            }
            COLUMN(Order_No_; "Source ID")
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
