public class FetchAndProcessAccounts implements Queueable {
  public void Execute(QueueableContext context) {
    List<Account> accountsList = [
      SELECT Id, Name, Priority__c
      FROM Account
      WHERE Priority__c = 'High'
    ];
    System.enqueueJob(new UpdateContactsForAccounts(accountsList));
  }
}