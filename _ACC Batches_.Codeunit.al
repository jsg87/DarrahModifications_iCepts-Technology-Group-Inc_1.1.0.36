Codeunit 50008 "ACC Batches"
{
    trigger OnRun()
    begin
        UpdateCreditBlock();
    end;
    local procedure MyItemsUpdateFields()
    var
        lvItem: Record Item;
        lvMyItem: Record "My Item";
    begin
        if lvMyItem.FindSet()then repeat if lvItem.Get(lvMyItem."Item No.")then begin
                    lvMyItem.Description:=lvItem.Description;
                    lvMyItem."Unit Price":=lvItem."Unit Price";
                    lvMyItem."Req. Category":=lvItem."Requisition Category";
                    lvMyItem."Item Lead Time":=lvItem."Lead Time Calculation";
                    lvMyItem."Last Direct Cost":=lvItem."Last Direct Cost";
                    lvMyItem."Reorder Point":=lvItem."Reorder Point";
                    lvMyItem."Reorder Quantity":=lvItem."Reorder Quantity";
                    lvMyItem.Modify();
                end;
            until lvMyItem.Next() = 0;
    end;
    local procedure UpdateCreditBlock()
    var
        lvCustomer: Record Customer;
        ACCFunctionLibrary: Codeunit "ACC Function Library";
    begin
        if lvCustomer.FindSet()then repeat lvCustomer.CalcFields(Balance);
                if lvCustomer.Balance > 0 then // if the total balance is over the credit limit
 if lvCustomer.Balance > lvCustomer."Credit Limit (LCY)" then begin
                        lvCustomer."Credit Block":=true;
                        lvCustomer.Modify();
                    end;
                if ACCFunctionLibrary.CustomerCheckPastDue(lvCustomer."No.")then begin
                    lvCustomer."Credit Block":=true;
                    lvCustomer.Modify();
                end;
            until lvCustomer.Next() = 0;
    end;
}
