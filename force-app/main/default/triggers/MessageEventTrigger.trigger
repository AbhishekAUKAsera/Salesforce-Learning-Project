trigger MessageEventTrigger on Message_Event__e(after insert) {
  if (Trigger.isAfter && Trigger.isInsert) {
    for (Message_Event__e event : Trigger.New) {
      if (event.Is_Event_Valid__c == true) {
        system.debug('**Records_Ids__c passed through platform events:'+event.Record_Ids__c);
      }
    }
  }

}