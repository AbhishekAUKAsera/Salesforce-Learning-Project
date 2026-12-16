//Tutorial Link: https://www.youtube.com/watch?v=XyY_aqKYFAs

//To fire a Platform event using Batch apex use Database.RaisesPlatformEvents Interface. This is done to do the error handling of Batch apex class using Platform event.

public with sharing class BatchClassForDemo implements Database.Batchable<Sobject>, Database.RaisesPlatformEvents {
  public Database.QueryLocator start(Database.BatchableContext bc) {
    return Database.getQueryLocator(
      'SELECT Id, Name FROM Account WHERE Industry = \'Energy\''
    );
  }
  public void execute(Database.BatchableContext bc, List<Account> accList) {
    for (Account acc : accList) {
      acc.Name = null; //exception will occur(Handle the exception which will occur here using Database.RaisesPlatformEvents)
    }
    update accList;
  }
  public void finish(Database.BatchableContext bc) {
    System.debug('Batch Class Completed');
  }
}