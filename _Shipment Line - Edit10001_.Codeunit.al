Codeunit 50101 "Shipment Line - Edit10001"
{
// BCUpgrade DRS 03/06/2023
//  OBJECT Modification "Shipment Line - Edit"(Codeunit 10001)
//  {
//    OBJECT-PROPERTIES
//    {
//      Date=02082019D;
//      Time=161544T;
//      Modified=Yes;
//      Version List=NAVNA10.00,DE17;
//    }
//    PROPERTIES
//    {
//      Target="Shipment Line - Edit"(Codeunit 10001);
//    }
//    CHANGES
//    {
//      { CodeModification  ;OriginalCode=BEGIN
//                                          SalesShipmentLine := Rec;
//                                          SalesShipmentLine.LOCKTABLE;
//                                          SalesShipmentLine.FIND;
//                                          SalesShipmentLine."Package Tracking No." := "Package Tracking No.";
//                                          SalesShipmentLine.MODIFY;
//                                          Rec := SalesShipmentLine;
//                                        END;
//  
//                           ModifiedCode=BEGIN
//                                          #1..4
//                                          SalesShipmentLine."Print Comment on Invoice" := "Print Comment on Invoice";  //DE17
//                                          SalesShipmentLine.MODIFY;
//                                          Rec := SalesShipmentLine;
//                                        END;
//  
//                           Target=OnRun }
//      { PropertyModification;
//                           Property=Version List;
//                           OriginalValue=NAVNA10.00;
//                           ModifiedValue=NAVNA10.00,DE17 }
//    }
//    CODE
//    {
//  
//      BEGIN
//      END.
//    }
//  }
//  
//  
}
