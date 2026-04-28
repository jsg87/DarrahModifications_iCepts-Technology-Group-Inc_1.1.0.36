PageExtension 50117 ICPPurchaseQuote extends "Purchase Quote"
{
    layout
    {
        addafter("No. of Archived Versions")
        {
            field("Your Reference"; Rec."Your Reference")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
    var //BCUPdate DRS  JobRecordLink: Record UnknownRecord14004708;
 AttachmentFileNames: array[100]of Text[260];
}
