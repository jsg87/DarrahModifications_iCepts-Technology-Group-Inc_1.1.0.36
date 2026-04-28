codeunit 50017 ICPJobPlanningLineHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Job Planning Line", 'OnAfterCopyFromItem', '', true, true)]
    local procedure "Job Planning Line_OnAfterCopyFromItem"(var JobPlanningLine: Record "Job Planning Line"; Job: Record "Job"; Item: Record "Item")
    begin
        //DE begin
        JobPlanningLine."Rev. No.":=Item."Rev. No.";
    //DE end
    end;
}
