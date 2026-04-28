codeunit 50037 ICPJobJnlPostLineHandler
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", 'OnAfterCopyJobJnlLine', '', true, true)]
    local procedure "Job Jnl.-Post Line_OnAfterCopyJobJnlLine"(var JobJournalLine: Record "Job Journal Line"; var JobJournalLine2: Record "Job Journal Line")
    var
        JobSerialNos: Record "Job Serial Nos.";
    begin
        //DE28 START
        //IF JobJournalLine2."Entry Type" = JobJournalLine2."Entry Type"::Production THEN  //Production is not a type
        IF JobJournalLine2."Serial No." <> '' THEN BEGIN
            JobSerialNos.SETRANGE("Job No.", JobJournalLine2."Job No.");
            JobSerialNos.SETRANGE("Serial No.", JobJournalLine2."Serial No.");
            IF JobSerialNos.FINDFIRST THEN BEGIN
                IF JobJournalLine2.Quantity > 0 THEN JobSerialNos.Posted:=TRUE
                ELSE
                BEGIN
                    JobSerialNos."Serial No. Allocated":=FALSE;
                    JobSerialNos.Posted:=FALSE;
                END;
                JobSerialNos.MODIFY;
            END;
        END;
    //DE28 FINISH
    end;
}
