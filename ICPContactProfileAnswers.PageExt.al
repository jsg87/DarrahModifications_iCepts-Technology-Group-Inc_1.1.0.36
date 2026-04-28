PageExtension 50185 ICPContactProfileAnswers extends "Contact Profile Answers"
{
    layout
    {
        addafter(Set)
        {
            field("Fill In Answer"; Rec."Fill In Answer")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = '';

                trigger OnValidate()
                begin
                    //DE43.1 begin
                    ContProfileAnswer.Get(Cont."No.", CurrentQuestionsChecklistCode, Rec."Line No.");
                    if Rec."Fill In Answer" <> xRec."Fill In Answer" then begin
                        ContProfileAnswer."Fill In Answer":=Rec."Fill In Answer";
                        ContProfileAnswer.Modify();
                    end
                    else
                    begin
                        ContProfileAnswer."Fill In Answer":=copystr(Rec.Description, 1, 50);
                        ContProfileAnswer.Modify();
                    end;
                //DE43.1 end
                end;
            }
        }
        moveafter(Description; Set)
    }
    trigger OnClosePage()
    var
        ProfileQuestionnaireLine3: Record "Profile Questionnaire Line";
    begin
        //DE43.1 begin
        IF ProfileQuestionnaireLine3.FINDSET()THEN REPEAT ProfileQuestionnaireLine3."Fill In Answer":='';
                ProfileQuestionnaireLine3.MODIFY();
            UNTIL ProfileQuestionnaireLine3.NEXT() = 0;
    //DE43.1 end
    end;
//Unsupported feature: Code Modification on "UpdateProfileAnswer(PROCEDURE 2)".
//procedure UpdateProfileAnswer();
//Parameters and return type have not been exported.
//>>>> ORIGINAL CODE:
//begin
/*
    IF NOT RunFormCode AND Set THEN
      TESTFIELD(Type,Type::Answer);

    #4..7
      ContProfileAnswer.VALIDATE("Profile Questionnaire Code",CurrentQuestionsChecklistCode);
      ContProfileAnswer.VALIDATE("Line No.","Line No.");
      ContProfileAnswer."Last Date Updated" := TODAY;
      ContProfileAnswer.INSERT(TRUE);
    END ELSE
      IF ContProfileAnswer.GET(Cont."No.",CurrentQuestionsChecklistCode,"Line No.") THEN
        ContProfileAnswer.DELETE(TRUE);
    */
//end;
//>>>> MODIFIED CODE:
//begin
/*
    #1..10
      //DE43.1 begin
      IF "Fill In Answer" <> '' THEN
        ContProfileAnswer."Fill In Answer" := "Fill In Answer"
      ELSE
        ContProfileAnswer."Fill In Answer" := Description;
      //DE43.1 end
    #11..14
    */
//end;
}
