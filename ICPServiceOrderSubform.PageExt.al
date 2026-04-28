PageExtension 50200 ICPServiceOrderSubform extends "Service Order Subform"
{
    Caption = 'Lines';

    layout
    {
        modify("Line No.")
        {
            ToolTip = 'Specifies the number of the line.';
        }
        modify(ServiceItemNo)
        {
            ToolTip = 'Specifies the service item number registered in the Service Item table.';
        }
        modify("Item No.")
        {
            ToolTip = 'Specifies the item number linked to this service item.';
        }
        modify("Service Item Group Code")
        {
            ToolTip = 'Specifies the code of the service item group for this item.';
        }
        modify("Ship-to Code")
        {
            ToolTip = 'Specifies a code for an alternate shipment address if you want to ship to another address than the one that has been entered automatically. This field is also used in case of drop shipment.';
        }
        modify("Variant Code")
        {
            ToolTip = 'Specifies the variant of the item on the line.';
        }
        modify("Serial No.")
        {
            ToolTip = 'Specifies the serial number of this item.';
        }
        modify(Description)
        {
            ToolTip = 'Specifies a description of this service item.';
        }
        modify("Description 2")
        {
            ToolTip = 'Specifies an additional description of this item.';
        }
        modify("Repair Status Code")
        {
            ToolTip = 'Specifies the repair status of this service item.';
        }
        modify("Service Shelf No.")
        {
            ToolTip = 'Specifies the number of the service shelf this item is stored on.';
        }
        modify(Warranty)
        {
            ToolTip = 'Specifies that warranty on either parts or labor exists for this item.';
        }
        modify("Warranty Starting Date (Parts)")
        {
            ToolTip = 'Specifies the starting date of the spare parts warranty for this item.';
        }
        modify("Warranty Ending Date (Parts)")
        {
            ToolTip = 'Specifies the ending date of the spare parts warranty for this item.';
        }
        modify("Warranty % (Parts)")
        {
            ToolTip = 'Specifies the percentage of spare parts costs covered by the warranty for this item.';
        }
        modify("Warranty % (Labor)")
        {
            ToolTip = 'Specifies the percentage of labor costs covered by the warranty for this item.';
        }
        modify("Warranty Starting Date (Labor)")
        {
            ToolTip = 'Specifies the starting date of the labor warranty for this item.';
        }
        modify("Warranty Ending Date (Labor)")
        {
            ToolTip = 'Specifies the ending date of the labor warranty for this item.';
        }
        modify("Contract No.")
        {
            ToolTip = 'Specifies the number of the service contract associated with the item or service on the line.';
        }
        modify("Fault Reason Code")
        {
            ToolTip = 'Specifies the fault reason code for the item.';
        }
        modify("Service Price Group Code")
        {
            ToolTip = 'Specifies the code of the service price group associated with the item.';
        }
        modify("Adjustment Type")
        {
            ToolTip = 'Specifies the adjustment type for the line.';
        }
        modify("Base Amount to Adjust")
        {
            ToolTip = 'Specifies the amount that the service line, linked to this service item line, will be adjusted to.';
        }
        modify("Fault Area Code")
        {
            ToolTip = 'Specifies the fault area code for this item.';
        }
        modify("Symptom Code")
        {
            ToolTip = 'Specifies the symptom code for this item.';
        }
        modify("Fault Code")
        {
            ToolTip = 'Specifies the fault code for this item.';
        }
        modify("Resolution Code")
        {
            ToolTip = 'Specifies the resolution code for this item.';
        }
        modify(Priority)
        {
            ToolTip = 'Specifies the service priority for this item.';
        }
        modify("Response Time (Hours)")
        {
            ToolTip = 'Specifies the estimated hours from order creation, to the time when the repair status of the item line changes from Initial, to In Process.';
        }
        modify("Response Date")
        {
            ToolTip = 'Specifies the estimated date when service should start on this service item line.';
        }
        modify("Response Time")
        {
            ToolTip = 'Specifies the estimated time when service should start on this service item.';
        }
        modify("Loaner No.")
        {
            ToolTip = 'Specifies the number of the loaner that has been lent to the customer in the service order to replace this item.';
        }
        modify("Vendor No.")
        {
            ToolTip = 'Specifies the number of the vendor of this item.';
        }
        modify("Vendor Item No.")
        {
            ToolTip = 'Specifies the number that the vendor uses for this item.';
        }
        modify("Starting Date")
        {
            ToolTip = 'Specifies the date when service on this item began and when the repair status changed to In process.';
        }
        modify("Starting Time")
        {
            ToolTip = 'Specifies the time when service on this item began and when the repair status changed to In process.';
        }
        modify("Finishing Date")
        {
            ToolTip = 'Specifies the finishing date of the service and when the repair status of this item changes to Finished.';
        }
        modify("Finishing Time")
        {
            ToolTip = 'Specifies the finishing time of the service and when the repair status of this item changes to Finished.';
        }
        modify("No. of Previous Services")
        {
            ToolTip = 'Specifies the number of services performed on service items with the same item and serial number as this service item.';
        }
    }
    actions
    {
        modify("&Line")
        {
            Caption = '&Line';
        }
        modify("Resource &Allocations")
        {
            Caption = 'Resource &Allocations';
            ToolTip = 'View or allocate resources, such as technicians or resource groups to service items. The allocation can be made by resource number or resource group number, allocation date and allocated hours. You can also reallocate and cancel allocations. You can only have one active allocation per service item.';
        }
        modify("Service Item Worksheet")
        {
            Caption = 'Service &Item Worksheet';
            ToolTip = 'View or edit information about service items, such as repair status, fault comments and codes, and cost. In this window, you can update information on the items such as repair status and fault and resolution codes. You can also enter new service lines for resource hours, for the use of spare parts and for specific service costs.';
        }
        modify(Troubleshooting)
        {
            Caption = 'Troubleshooting';
            ToolTip = 'View or edit information about technical problems with a service item.';
        }
        modify("Fault/Resol. Codes Relations")
        {
            Caption = '&Fault/Resol. Codes Relationships';
            ToolTip = 'View or edit the relationships between fault codes, including the fault, fault area, and symptom codes, as well as resolution codes and service item groups. It displays the existing combinations of these codes for the service item group of the service item from which you accessed the window and the number of occurrences for each one.';
        }
        modify(Dimensions)
        {
            Caption = 'Dimensions';
            ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
        }
        modify("Co&mments")
        {
            Caption = 'Co&mments';
        }
        modify(Faults)
        {
            Caption = 'Faults';
            ToolTip = 'View or edit the different fault codes that you can assign to service items. You can use fault codes to identify the different service item faults or the actions taken on service items for each combination of fault area and symptom codes.';
        }
        modify(Resolutions)
        {
            Caption = 'Resolutions';
            ToolTip = 'View or edit the different resolution codes that you can assign to service items. You can use resolution codes to identify methods used to solve typical service problems.';
        }
        modify(Internal)
        {
            Caption = 'Internal';
            ToolTip = 'View or reregister internal comments for the service item. Internal comments are for internal use only and are not printed on reports.';
        }
        modify(Accessories)
        {
            Caption = 'Accessories';
            ToolTip = 'View or register comments for the accessories to the service item.';
        }
        modify("Lent Loaners")
        {
            Caption = 'Lent Loaners';
            ToolTip = 'View the loaners that have been lend out temporarily to replace the service item.';
        }
        modify("Service Item &Log")
        {
            Caption = 'Service Item &Log';
            ToolTip = 'View a list of the service item changes that have been logged, for example, when the warranty has changed or a component has been added. This window displays the field that was changed, the old value and the new value, and the date and time that the field was changed.';
        }
        modify("F&unctions")
        {
            Caption = 'F&unctions';
        }
        modify("Adjust Service Price")
        {
            Caption = 'Adjust Service Price';
            ToolTip = 'Adjust existing service prices according to changed costs, spare parts, and resource hours. Note that prices are not adjusted for service items that belong to service contracts, service items with a warranty, items service on lines that are partially or fully invoiced. When you run the service price adjustment, all discounts in the order are replaced by the values of the service price adjustment.';
        }
        modify("&Receive Loaner")
        {
            Caption = '&Receive Loaner';
            ToolTip = 'Record that the loaner is received at your company.';
        }
        modify("Create Service Item")
        {
            Caption = 'Create Service &Item';
            ToolTip = 'Create a new service item card for the item on the document.';
        }
        modify("Get St&d. Service Codes")
        {
            Caption = 'Get St&d. Service Codes';
            ToolTip = 'Insert service order lines that you have set up for recurring services. ';
        }
        modify("O&rder")
        {
            Caption = 'O&rder';
        }
        modify("Service Lines")
        {
            Caption = 'Service Lin&es';
            ToolTip = 'View or edit the related service lines.';
        }
    }
}
