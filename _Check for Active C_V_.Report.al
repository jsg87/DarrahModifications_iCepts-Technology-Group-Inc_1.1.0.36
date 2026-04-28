Report 50112 "Check for Active C/V"
{
    // DE90
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                field(CV; CV)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Type';
                }
                field(numOfYears; numOfYears)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Number of Years';
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
    trigger OnPostReport()
    begin
        case CV of CV::Customer: begin
            if Customer.FindSet then begin
                repeat CustomerLedgerEntries.SetRange("Customer No.", Customer."No.");
                    CustomerLedgerEntries.SetFilter("Posting Date", '>%1', DateWithYears);
                    if CustomerLedgerEntries.FindSet then begin
                        Customer."Active Status":=Customer."active status"::Active;
                    //Customer.MODIFY;
                    end
                    else
                    begin
                        Customer."Active Status":=Customer."active status"::Inactive;
                        Customer.Modify;
                    end;
                until Customer.Next = 0;
            end;
        end;
        CV::Vendor: begin
            if Vendor.FindSet then begin
                repeat VendorLedgerEntries.SetRange("Vendor No.", Vendor."No.");
                    VendorLedgerEntries.SetFilter("Posting Date", '>%1', DateWithYears);
                    if VendorLedgerEntries.FindSet then begin
                        Vendor."Active Status":=Vendor."active status"::Active;
                    //Vendor.MODIFY;
                    end
                    else
                    begin
                        Vendor."Active Status":=Vendor."active status"::Inactive;
                        Vendor.Modify;
                    end;
                until Vendor.Next = 0;
            end;
        end;
        CV::Both: begin
            if Customer.FindSet then begin
                repeat CustomerLedgerEntries.SetRange("Customer No.", Customer."No.");
                    CustomerLedgerEntries.SetFilter("Posting Date", '>%1', DateWithYears);
                    if CustomerLedgerEntries.FindSet then begin
                        Customer."Active Status":=Customer."active status"::Active;
                    //Customer.MODIFY;
                    end
                    else
                    begin
                        Customer."Active Status":=Customer."active status"::Inactive;
                        Customer.Modify;
                    end;
                until Customer.Next = 0;
            end;
            if Vendor.FindSet then begin
                repeat VendorLedgerEntries.SetRange("Vendor No.", Vendor."No.");
                    VendorLedgerEntries.SetFilter("Posting Date", '>%1', DateWithYears);
                    if VendorLedgerEntries.FindSet then begin
                        Vendor."Active Status":=Vendor."active status"::Active;
                    //Vendor.MODIFY;
                    end
                    else
                    begin
                        Vendor."Active Status":=Vendor."active status"::Inactive;
                        Vendor.Modify;
                    end;
                until Vendor.Next = 0;
            end;
        end;
        end;
    end;
    trigger OnPreReport()
    begin
        if numOfYears < 0 then Error('Must select number of years.');
        Evaluate(YearsFormula, Format(-1 * numOfYears) + 'Y');
        DateWithYears:=CalcDate(YearsFormula, Today);
    end;
    var CV: Option Customer, Vendor, Both;
    numOfYears: Integer;
    Vendor: Record Vendor;
    Customer: Record Customer;
    VendorLedgerEntries: Record "Vendor Ledger Entry";
    CustomerLedgerEntries: Record "Cust. Ledger Entry";
    DateWithYears: Date;
    YearsFormula: DateFormula;
}
