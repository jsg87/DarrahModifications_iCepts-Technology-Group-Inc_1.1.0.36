reportextension 50001 "ICPSalesInvoiceNA" extends "Sales Invoice NA"
{
    RDLCLayout = './Layouts/ICPSalesInvoiceNACustom.rdlc';

    dataset
    {
        add("Sales Invoice Header")
        {
            column(LocationCode; "Location Code")
            {
            }
            column(OrderDate; "Order Date")
            {
            }
            column(PackageTrackingNo; "Package Tracking No.")
            {
            }
            column(SelltoContact; "Sell-to Contact")
            {
            }
            column(SelltoPhoneNo; "Sell-to Phone No.")
            {
            }
            column(LocationPhone; location."Phone No.")
            {
            }
            column(locationFaxno; location."Fax No.")
            {
            }
        }
        modify("Sales Invoice Header")
        {
        trigger OnAfterAfterGetRecord()
        begin
            if not Location.get("Sales Invoice Header"."Location Code")then clear(Location);
        end;
        }
    }
    var Location: Record Location;
}
