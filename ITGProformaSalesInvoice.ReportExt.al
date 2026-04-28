reportextension 50006 ITGProformaSalesInvoice extends "Standard Sales - Pro Forma Inv"
{
    /*
    iCepts WRW 10/28/24 - RFM10498 Proforma Sales Invoice - Report Object 1302
    */
    RDLCLayout = './Layouts/ITGProformaSalesInvoice.rdl';

    dataset
    {
        add(Header)
        {
            column(Customer__PO_No_; "External Document No.")
            {
            }
            column(Customer__PO_Date_; "Order Date")
            {
            }
            column(Payment__Terms_Code_; "Payment Terms Code")
            {
            }
            column(Payment__Method_Code_; "Payment Method Code")
            {
            }
            Column(CompanyInfoPicture; CompanyInfoTemp.Picture)
            {
            }
            column(ISOTag; CompanyInfoTemp."Footer Picture")
            {
            }
            Column(Bank__Name_Description; WireTransferInformation."Bank Name Description")
            {
            }
            column(Bank__Address_Description; WireTransferInformation."Bank Address Description")
            {
            }
            column(Swift__Code_Information; WireTransferInformation."Swift Code")
            {
            }
            column(Account__Name_Information; WireTransferInformation."Account Name")
            {
            }
            column(ABA__Routing_No_Information; WireTransferInformation."ABA / Routing No.")
            {
            }
            column(Account__No_Information; WireTransferInformation."Account No.")
            {
            }
            column(Ship_to_Name; "Ship-to Name")
            {
            }
            column(Ship_to_Name_2; "Ship-to Name 2")
            {
            }
            Column(Ship_to_Address; "Ship-to Address")
            {
            }
            column(Ship_to_Address_2; "Ship-to Address 2")
            {
            }
            column(Ship_to_City; "Ship-to City")
            {
            }
            column(Ship_to_Post_Code; "Ship-to Post Code")
            {
            }
            column(Ship_to_County; "Ship-to County")
            {
            }
            column(Ship_to_Country_Region_Code; "Ship-to Country/Region Code")
            {
            }
            column(Cust__Shipping_Acct__No_; "Cust. Shipping Acct. No.")
            {
            }
            column(Shipping_Agent_Code; "Shipping Agent Code")
            {
            }
            column(Shipping_Agent_Service_Code; "Shipping Agent Service Code")
            {
            }
        }
        modify(Header)
        {
        trigger OnBeforePreDataItem()
        begin
            CompanyInfoTemp.get;
            CompanyInfoTemp.CalcFields("Footer Picture");
            CompanyInfoTemp.CalcFields(Picture);
            WireTransferInformation.Reset();
            If WireTransferInformation.get then;
        end;
        }
    }
    var CompanyInfoTemp: Record "Company Information";
    WireTransferInformation: Record ITGWireTransferInformationPSI;
}
