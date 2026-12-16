global class BatchLogCleaner implements Database.Batchable<SObject>, Database.Stateful {
  public integer totalRecordsDeleted = 0;
  public Database.QueryLocator Start(Database.BatchableContext bc) {
    return Database.getQueryLocator(
      [SELECT Id, Name FROM Log_a_Error__c WHERE CreatedDate = Today]
    );
  }

  public void execute(
    Database.BatchableContext bc,
    List<Log_a_Error__c> scope
  ) {
    delete scope;
    totalRecordsDeleted += scope.size();
  }

  public void finish(Database.BatchableContext bc) {
    System.debug(
      'Batch Job Completed With Total Records deleted ' + totalRecordsDeleted
    );
  }
}