Codeunit 50365 "ICPFormatAddress"
{
    var FormatAddress: Codeunit "Format Address";
    PROCEDURE CustomerLabels(VAR AddrArray: ARRAY[8]OF Text[50]; VAR Cust: Record Customer);
    BEGIN
        //DE begin - Added "No." and removed Contact
        FormatAddress.FormatAddr(AddrArray, Cust."No.", Cust.Name, Cust."Name 2", Cust.Address, Cust."Address 2", Cust.City, Cust."Post Code", Cust.County, ''); //took out "Country/Region Code"                                     //DE end
    END;
    PROCEDURE SalesRcptOrigShipTo(VAR AddrArray: ARRAY[8]OF Text[50]; VAR ReturnReceiptHeader: Record "Return Receipt Header");
    BEGIN
        //DE 
        FormatAddress.FormatAddr(AddrArray, ReturnReceiptHeader."Orig. Ship-to Name", ReturnReceiptHeader."Orig. Ship-to Name 2", ReturnReceiptHeader."Orig. Ship-to Contact", ReturnReceiptHeader."Orig. Ship-to Address", ReturnReceiptHeader."Orig. Ship-to Address 2", ReturnReceiptHeader."Orig. Ship-to City", ReturnReceiptHeader."Orig. Ship-to Post Code", ReturnReceiptHeader."Orig. Ship-to County", ReturnReceiptHeader."Orig. Ship-to Country Code");
    //DE
    end;
    PROCEDURE VendorLabels(VAR AddrArray: ARRAY[8]OF Text[50]; VAR Vend: Record Vendor);
    BEGIN
        //DE begin - Added "No." and removed Contact and Country
        FormatAddress.FormatAddr(AddrArray, Vend."No.", Vend.Name, Vend."Name 2", Vend.Address, Vend."Address 2", Vend.City, Vend."Post Code", Vend.County, '');
    //DE end
    END;
    PROCEDURE JobBillTo(VAR AddrArray: ARRAY[8]OF Text[50]; VAR pJob: Record Job);
    BEGIN
        FormatAddress.FormatAddr(AddrArray, pJob."Bill-to Name", pJob."Bill-to Name 2", pJob."Bill-to Contact", pJob."Bill-to Address", pJob."Bill-to Address 2", pJob."Bill-to City", pJob."Bill-to Post Code", '', pJob."Bill-to Country/Region Code");
    END;
    PROCEDURE SalesCrMemoOrigShipTo(VAR AddrArray: ARRAY[8]OF Text[50]; VAR SalesCrMemoHeader: Record "Sales Cr.Memo Header");
    BEGIN
        FormatAddress.FormatAddr(AddrArray, SalesCrMemoHeader."Orig. Ship-to Name", SalesCrMemoHeader."Orig. Ship-to Name 2", SalesCrMemoHeader."Orig. Ship-to Contact", SalesCrMemoHeader."Orig. Ship-to Address", SalesCrMemoHeader."Orig. Ship-to Address 2", SalesCrMemoHeader."Orig. Ship-to City", SalesCrMemoHeader."Orig. Ship-to Post Code", SalesCrMemoHeader."Orig. Ship-to County", SalesCrMemoHeader."Orig. Ship-to Country Code");
    END;
}
