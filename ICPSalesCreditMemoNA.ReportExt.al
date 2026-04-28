reportextension 50002 ICPSalesCreditMemoNA extends "Sales Credit Memo NA"
{
    dataset
    {
        add("Sales Cr.Memo Header")
        {
            column(YourReference; "Your Reference")
            {
            }
            column(ISOTag; CompanyInfoTemp."Footer Picture")
            {
            }
        }
        modify("Sales Cr.Memo Header")
        {
        trigger OnBeforePreDataItem()
        begin
            CompanyInfoTemp.get;
            CompanyInfoTemp.CalcFields("Footer Picture");
        end;
        }
    }
    var CompanyInfoTemp: Record "Company Information";
}
