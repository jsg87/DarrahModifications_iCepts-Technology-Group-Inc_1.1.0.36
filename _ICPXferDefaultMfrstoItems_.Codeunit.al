Codeunit 50000 "ICPXferDefaultMfrstoItems"
{
    trigger OnRun()
    begin
        if ItemT.FindSet then repeat if ItemT."Manufacturer Code" = '' then begin
                    if GenProdPostingGroupT.Get(ItemT."Gen. Prod. Posting Group")then begin
                        ItemT."Manufacturer Code":=GenProdPostingGroupT."Default Manufacturer Code";
                        ItemT.Modify(false);
                    end;
                end;
            until ItemT.Next = 0;
    end;
    var GenProdPostingGroupT: Record "Gen. Product Posting Group";
    ItemT: Record Item;
}
