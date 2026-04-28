PageExtension 50222 ICPWhseShipReceiveActivities extends "Whse Ship & Receive Activities"
{
    layout
    {
        modify(Internal)
        {
            Visible = false;
        }
        modify("Invt. Picks Until Today")
        {
            Visible = false;
        }
        modify("Invt. Put-aways Until Today")
        {
            Visible = false;
        }
    }
}
