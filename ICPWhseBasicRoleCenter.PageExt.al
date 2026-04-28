PageExtension 50219 ICPWhseBasicRoleCenter extends "Whse. Basic Role Center"
{
    actions
    {
        //Unsupported feature: Property Modification (Name) on ""Sales Order Shipping"(Action 1480000)".
        modify(PurchaseReturnOrders)
        {
            Visible = false;
        }
        modify(TransferOrders)
        {
            Visible = false;
        }
        modify(ReleasedProductionOrders)
        {
            Visible = false;
        }
        modify(SalesReturnOrders)
        {
            Visible = false;
        }
        modify(InventoryPicks)
        {
            Visible = false;
        }
        modify(InventoryPutaways)
        {
            Visible = false;
        }
        modify(BinContents)
        {
            Visible = false;
        }
        modify(Customers)
        {
            Visible = false;
        }
        modify(Vendors)
        {
            Visible = false;
        }
        modify(ShippingAgents)
        {
            Visible = false;
        }
        modify(ItemReclassificationJournals)
        {
            Visible = false;
        }
        modify(PhysInventoryJournals)
        {
            Visible = false;
        }
        modify("Posted Invt. Picks")
        {
            Visible = false;
        }
        modify("Posted Invt. Put-aways")
        {
            Visible = false;
        }
        addafter(Items)
        {
            action(Contacts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Contacts';
                RunObject = Page "Contact List";
            }
        }
        addafter("Sales Order Shipping")
        {
            action("<Action51>")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
            }
        }
    }
}
