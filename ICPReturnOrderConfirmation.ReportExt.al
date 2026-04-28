reportextension 50000 ICPReturnOrderConfirmation extends "Return Order Confirmation"
{
    //  Sample for reference... had to replicate report DRS 02/16/2023
    dataset
    {
        modify("Sales Header")
        {
        /*    trigger OnAfterAfterGetRecord()
               var

               begin
                   //DE11
                   if "Sales Line"."Return Action" <> '' then begin
                       if ReturnAttrib.Get(ReturnAttrib."item attribute"::Action, "Sales Line"."Return Action") then
                           ReturnAction := ReturnAttrib.Description
                       else
                           ReturnAction := '';
                   end else
                       ReturnAction := '';
                   if "Sales Line"."Return/Restock" <> '' then begin
                       if ReturnAttrib2.Get(ReturnAttrib."item attribute"::"Return/Restock", "Sales Line"."Return/Restock") then
                           RestockDesc := ReturnAttrib2.Description
                       else
                           RestockDesc := '';
                   end else
                       RestockDesc := '';
                   //end DE11

               end;
    */
        }
    }
    requestpage
    {
    // Add changes to the requestpage here
    }
    rendering
    {
    }
}
