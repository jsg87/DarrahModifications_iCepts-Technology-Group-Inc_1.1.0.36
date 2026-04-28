TableExtension 50156 ICPPurchasesPayablesSetup extends "Purchases & Payables Setup"
{
    fields
    {
        field(50001; "Stop Print Receiver"; Boolean)
        {
            Description = 'Stops printing the Receive Doc. when Post and Print and Receive and Invoice';
        }
        field(60000; "Purch Order Comment 1"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60001; "Purch Order Comment 2"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60002; "Purch Order Comment 3"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60003; "Purch Order Comment 4"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60004; "Purch Order Comment 5"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60005; "Purch Order Comment 6"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60006; "Purch Order Comment 7"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60007; "Purch Order Comment 8"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60008; "Purch Order Comment 9"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60009; "Purch Order Comment 10"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60010; "Purch Order Comment 11"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60011; "Purch Order Comment 12"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60012; "Purch Order Comment 13"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60013; "Purch Order Comment 14"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60014; "Purch Order Comment 15"; Text[50])
        {
            Description = 'FP6.2.02';
        }
        field(60015; "Paym. Disc. on Item Lines"; Boolean)
        {
            Description = 'FP6.2.13';
            InitValue = true;
        }
        field(60016; "Paym. Disc. on GL Lines"; Boolean)
        {
            Description = 'FP6.2.13';
            InitValue = true;
        }
        field(60017; "Paym. Disc. on Res. Lines"; Boolean)
        {
            Description = 'FP6.2.13';
            InitValue = true;
        }
    }
}
