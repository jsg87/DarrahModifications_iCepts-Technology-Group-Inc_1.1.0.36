PageExtension 50213 ICPConfigPackages extends "Config. Packages"
{
    actions
    {
        addafter(ValidatePackage)
        {
            action("View Errors")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'View Errors';
                Caption = 'View Errors';
                RunObject = Page "Config. Package Errors";
            }
        }
    }
}
