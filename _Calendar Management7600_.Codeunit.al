Codeunit 50900 "Calendar Management7600"
{
    trigger OnRun()
    begin
    end;
    PROCEDURE CalcDateBOC3(OrgDateExpression: Text[30]; OrgDate: Date; FirstSourceType: Option Company, Customer, Vendor, Location, "Shipping Agent"; FirstSourceCode: Code[20]; FirstAddCode: Code[20]; SecondSourceType: Option Company, Customer, Vendor, Location, "Shipping Agent"; SecondSourceCode: Code[20]; SecondAddCode: Code[20]; CheckBothCalendar: Boolean): Date VAR
        CompanyInfo: Record "Company Information";
        CalendarMgt: Codeunit "Calendar Management";
        FirstCalCode: Code[10];
        SecondCalCode: Code[10];
        LoopTerminator: Boolean;
        LoopCounter: Integer;
        NewDate: Date;
        TempDesc: Text[30];
        Nonworking: Boolean;
        Nonworking2: Boolean;
        LoopFactor: Integer;
        CalConvTimeFrame: Integer;
        DateFormula: DateFormula;
        Ok: Boolean;
        NegDateFormula: DateFormula;
    BEGIN
    /*   //Use to foward calc Time
          IF (FirstSourceType = FirstSourceType::"Shipping Agent") AND
             ((FirstSourceCode = '') OR (FirstAddCode = ''))
          THEN BEGIN
              FirstSourceType := FirstSourceType::Company;
              FirstSourceCode := '';
              FirstAddCode := '';
          END;
          IF (SecondSourceType = SecondSourceType::"Shipping Agent") AND
             ((SecondSourceCode = '') OR (SecondAddCode = ''))
          THEN BEGIN
              SecondSourceType := SecondSourceType::Company;
              SecondSourceCode := '';
              SecondAddCode := '';
          END;
          IF (FirstSourceType = FirstSourceType::Location) AND
             (FirstSourceCode = '')
          THEN BEGIN
              FirstSourceType := FirstSourceType::Company;
              FirstSourceCode := '';
          END;
          IF (SecondSourceType = SecondSourceType::Location) AND
                                            (SecondSourceCode = '')
                                         THEN BEGIN
              SecondSourceType := SecondSourceType::Company;
              SecondSourceCode := '';
          END;
          IF CompanyInfo.GET THEN
              CalConvTimeFrame := CALCDATE(CompanyInfo."Cal. Convergence Time Frame", WORKDATE) - WORKDATE;

          FirstCalCode := GetCalendarCode(FirstSourceType, FirstSourceCode, FirstAddCode);
          SecondCalCode := GetCalendarCode(SecondSourceType, SecondSourceCode, SecondAddCode);
          EVALUATE(DateFormula, OrgDateExpression);
          EVALUATE(NegDateFormula, '<-0D>');

          IF OrgDate = 0D THEN
              OrgDate := WORKDATE;
          IF (CALCDATE(DateFormula, OrgDate) >= OrgDate) AND (DateFormula <> NegDateFormula) THEN
              LoopFactor := 1
          ELSE
              LoopFactor := -1;

          NewDate := OrgDate;
          IF CALCDATE(DateFormula, OrgDate) <> OrgDate THEN BEGIN
              REPEAT
                  NewDate := NewDate + LoopFactor;
                  IF CheckBothCalendars AND (FirstCalCode = '') AND (SecondCalCode <> '') THEN
                      Ok := NOT (
                        CheckCustomizedDateStatus(
                          SecondSourceType, SecondSourceCode, SecondAddCode, SecondCalCode, NewDate, TempDesc))
                  ELSE
                      Ok := NOT (
                        CheckCustomizedDateStatus(
                          FirstSourceType, FirstSourceCode, FirstAddCode, FirstCalCode, NewDate, TempDesc));
                  IF Ok THEN
                      LoopCounter := LoopCounter + 1;
                  //IF NewDate >= OrgDate + CalConvTimeFrame THEN
                  IF NewDate <= OrgDate + CalConvTimeFrame THEN
                      LoopCounter := ABS(CALCDATE(DateFormula, OrgDate) - OrgDate);
              UNTIL LoopCounter = ABS(CALCDATE(DateFormula, OrgDate) - OrgDate);
          END;

          LoopCounter := 0;
          REPEAT
              LoopCounter := LoopCounter + 1;
              Nonworking :=
               CheckCustomizedDateStatus(
                  FirstSourceType, FirstSourceCode, FirstAddCode, FirstCalCode, NewDate, TempDesc);
              Nonworking2 :=
                CheckCustomizedDateStatus(
                  SecondSourceType, SecondSourceCode, SecondAddCode, SecondCalCode, NewDate, TempDesc);
              IF Nonworking THEN BEGIN
                  NewDate := NewDate + LoopFactor;
              END ELSE BEGIN
                  IF NOT CheckBothCalendars THEN BEGIN
                      EXIT(NewDate);
                  END ELSE BEGIN
                      IF (Nonworking = FALSE) AND
                         (Nonworking2 = FALSE) THEN
                          EXIT(NewDate)
                      ELSE
                          NewDate := NewDate + LoopFactor;
                  END;
              END;
              IF LoopCounter >= CalConvTimeFrame THEN
                  LoopTerminator := TRUE;
          UNTIL LoopTerminator = TRUE;
          EXIT(NewDate); */
    END;
}
