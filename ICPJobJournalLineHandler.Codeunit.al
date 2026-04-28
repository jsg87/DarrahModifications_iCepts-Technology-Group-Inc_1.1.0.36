codeunit 50016 ICPJobJournalLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", 'OnAfterDeleteEvent', '', false, False)]
    local procedure onAfterDeleteJobJournalLine(var Rec: Record "Job Journal Line")
    var
        JobSerialNo: Record "Job Serial Nos.";
    Begin
        //DE28 START
        IF rec."Serial No." <> '' THEN BEGIN
            JobSerialNo.RESET;
            JobSerialNo.SETRANGE("Job No.", rec."Job No.");
            JobSerialNo.SETRANGE("Serial No.", rec."Serial No.");
            IF JobSerialNo.FINDFIRST THEN BEGIN
                JobSerialNo."Serial No. Allocated":=FALSE;
                JobSerialNo.MODIFY(TRUE);
            END;
        END;
    //DE28 FINISH
    end;
    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", 'OnAfterInsertEvent', '', false, False)]
    local procedure onAfterInsertJobJournalLine(var Rec: Record "Job Journal Line")
    Begin
        //DE begin
        rec."Gen. Bus. Posting Group":='ALL';
    //DE end
    end;
    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", 'OnBeforeCopyFromItem', '', true, true)]
    local procedure "Job Journal Line_OnBeforeCopyFromItem"(var JobJournalLine: Record "Job Journal Line"; Item: Record "Item"; var IsHandled: Boolean)
    begin
        //DE begin
        IF Item."Item Tracking Code" <> '' THEN JobJournalLine."Serial No. Item":=TRUE;
    //DE end
    end;
}
