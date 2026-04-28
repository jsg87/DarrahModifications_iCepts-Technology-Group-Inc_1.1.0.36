Table 50014 "Customer Shipping Label"
{
    fields
    {
        field(10; "Customer No."; Code[20])
        {
            TableRelation = Customer;
        }
        field(15; "Label Report ID"; Integer)
        {
            TableRelation = AllObjWithCaption."Object ID" where("Object Type"=const(Report));
        }
        field(20; "Auto Print Label"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Customer No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
