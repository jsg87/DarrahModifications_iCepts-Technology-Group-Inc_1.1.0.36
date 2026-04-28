codeunit 50030 ICPContProfileAnswersHandler
{
    //BCUpgrade DRS - All events need more work! 
    [EventSubscriber(ObjectType::Page, Page::"Contact Profile Answers", 'OnAfterValidateEvent', 'Set', false, false)]
    local procedure ContactProfileAnswersOnAfterUpdateProfileAnswer(var rec: Record "Profile Questionnaire Line"; xrec: Record "Profile Questionnaire Line")
    begin
    //DE43.1 begin
    /*BCUPGRADE DRS
           IF REC."Fill In Answer" <> '' THEN
              ContProfileAnswer."Fill In Answer" := REC."Fill In Answer"
          ELSE
              ContProfileAnswer."Fill In Answer" := ProfileQuestionnaireLine.Description; */
    //DE43.1 end
    end;
    [EventSubscriber(ObjectType::Page, Page::"Contact Profile Answers", 'OnClosePageEvent', '', false, false)]
    local procedure ContactProfileAnswersOnClosePageEvent()
    var
        ProfileQuestionnaireLine3: Record "Profile Questionnaire Line";
    begin
        //DE43.1 begin
        IF ProfileQuestionnaireLine3.FINDSET()THEN REPEAT ProfileQuestionnaireLine3."Fill In Answer":='';
                ProfileQuestionnaireLine3.MODIFY();
            UNTIL ProfileQuestionnaireLine3.NEXT() = 0;
    //DE43.1 end
    end;
}
