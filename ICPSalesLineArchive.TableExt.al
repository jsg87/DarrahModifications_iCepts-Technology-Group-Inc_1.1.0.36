TableExtension 50173 ICPSalesLineArchive extends "Sales Line Archive"
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Cross-Reference No."(Field 5705)".
        //Unsupported feature: Property Insertion (Description) on ""Cross-Reference No."(Field 5705)".
        field(50000; "Rev. No."; Code[5])
        {
            Description = 'DE';
            Editable = false;
        }
        field(50001; "Lead Time"; Text[20])
        {
            Description = 'DE6.6';
        }
        field(50003; "Router Type"; Option)
        {
            Description = 'DE';
            Editable = false;
            OptionCaption = ' ,Assembly,Manufacturing';
            OptionMembers = " ", Assembly, Manufacturing;

            trigger OnValidate()
            var
                /* BCUpdate DRS
                 ItemPlanningT: Record UnknownRecord14004358;
                 ItemTaskFrom: Record UnknownRecord14004361;
                 ItemTaskTo: Record UnknownRecord14004361;
                 ItemTaskTest: Record UnknownRecord14004361; */
                NoOfTasks: Integer;
                JobTaskIndentCU: Codeunit "Job Task-Indent";
            begin
            end;
        }
        field(50004; "Unit Price Warn. Date"; Date)
        {
            Description = 'DE23';
        }
        field(50005; "Unit Price Warn. User ID"; Code[50])
        {
            Description = 'DE23';
        }
        field(50020; "Salesperson 1 Code"; Code[10])
        {
            Description = 'DE3';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50021; "Salesperson 2 Code"; Code[10])
        {
            Description = 'DE3';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
            end;
        }
        field(50022; "Salesperson 1 Comm."; Decimal)
        {
            Description = 'DE3';
        }
        field(50023; "Salesperson 2 Comm."; Decimal)
        {
            Description = 'DE3';
        }
        field(50025; "Customer Name"; Text[50])
        {
            CalcFormula = lookup("Sales Header"."Sell-to Customer Name" where("Document Type"=field("Document Type"), "No."=field("Document No.")));
            Description = 'DE6';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50026; "Print Comment on Invoice"; Boolean)
        {
            Description = 'DE17';
        }
        field(50030; "Ready for Picking"; Boolean)
        {
            CalcFormula = lookup("Sales Header"."Ready for Picking" where("Document Type"=field("Document Type"), "No."=field("Document No.")));
            Description = 'DE5,Flowfield';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50031; "Shipping Advice"; Option)
        {
            Caption = 'Shipping Advice';
            Description = 'DE6.1';
            Editable = false;
            OptionCaption = 'Partial,Complete';
            OptionMembers = Partial, Complete;
        }
        field(50033; "Return Action"; Code[10])
        {
            Caption = 'Action';
            Description = 'DE11';
            TableRelation = "Return Attributes".Code where("Item Attribute"=const(Action));
        }
        field(50034; "Return/Restock"; Code[10])
        {
            Description = 'DE11';
            TableRelation = "Return Attributes".Code where("Item Attribute"=const("Return/Restock"));
        }
        field(50120; "Order Status"; Option)
        {
            CalcFormula = lookup("Sales Header".Status where("Document Type"=field("Document Type"), "No."=field("Document No.")));
            Caption = 'Status';
            Description = 'DE5,Flowfield';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment';
            OptionMembers = Open, Released, "Pending Approval", "Pending Prepayment";
        }
        field(50121; "Inv. Discount %"; Decimal)
        {
            Description = 'DE6';
            MaxValue = 100;
            MinValue = 0;
        }
        field(50122; "Order Date"; Date)
        {
            Description = 'DE18';
        }
    }
}
