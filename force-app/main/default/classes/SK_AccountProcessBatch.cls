global class SK_AccountProcessBatch implements Database.Batchable<sobject>, Database.Stateful, Database.RaisesPlatformEvents {
  global List<string> errorRecordsId = new List<String>();
  global Database.QueryLocator start(Database.BatchableContext bc) {
    return Database.getQueryLocator(
      'SELECT Id, Name, Type, Rating, Industry FROM Account LIMIT 1000'
    );
  }

  global void execute(Database.BatchableContext BC, List<Sobject> scope) {
    List<Account> accountListForUpdate = new List<Account>();
    for (Sobject s : scope) {
      Account acc = (Account) s;
      if (acc.Type != null) {
        if (acc.Type.equalsIgnoreCase('Customer-Direct'))
          s.put('Rating', 'Hot');
        accountListForUpdate.add(acc);
      }
    }
    if (accountListForUpdate.size() > 0) {
      Database.SaveResult[] srList = database.update(
        accountListForUpdate,
        false
      );
      Integer recordIndex = 0;
      for (Database.SaveResult sr : srList) {
        if (!sr.isSuccess()) {
          for (Database.error err : sr.getErrors()) {
            System.debug(
              'The following error has occurred.' +
              err.getStatusCode() +
              ': ' +
              err.getMessage()
            );
            errorRecordsId.add(accountListForUpdate[recordIndex].id);
          }
        }
        recordIndex++;
      }
    }
  }

  global void Finish(Database.BatchableContext BC) {
    System.debug('*****failed Record Ids: ' + String.join(errorRecordsId, ','));

    Message_Event__e MesEvent = new Message_Event__e(
      Event_Info__c = 'Account records failed during SK_AccountProcessBatch processing',
      Is_Event_Valid__c = true,
      Event_Publisher__c = 'SK_AccountProcessBatch',
      Record_Ids__c = string.join(errorRecordsId, ',')
    );

    Database.SaveResult sr = EventBus.publish(MesEvent);
    if (sr.isSuccess()) {
      System.debug('Successfully published event.');
    } else {
      for (Database.Error err : sr.getErrors()) {
        System.debug(
          'Error returned: ' +
          err.getStatusCode() +
          ' - ' +
          err.getMessage()
        );
      }
    }
  }
}