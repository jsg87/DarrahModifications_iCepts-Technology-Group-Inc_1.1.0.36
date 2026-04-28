PageExtension 50195 ICPCatalogItemCard extends "Catalog Item Card"
{
    layout
    {
        addafter(Invoicing)
        {
            group("Posting Groups")
            {
                Caption = 'Posting Groups';

                field("Def. Gen. Prod. Posting Group"; Rec."Def. Gen. Prod. Posting Group")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Def. Inventory Posting Group"; Rec."Def. Inventory Posting Group")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Def. Tax Group Code"; Rec."Def. Tax Group Code")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }
}
