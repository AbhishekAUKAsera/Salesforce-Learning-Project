public class UpdateContactsForAccounts implements Queueable {
  private List<Account> Accounts;

  public UpdateContactsForAccounts(List<Account> accounts) {
    this.Accounts = accounts;
  }

  public void Execute(QueueableContext context) {
    Set<Id> accountIds = new Set<Id>();
    for (Account acc : Accounts) {
      accountIds.add(acc.id);
    }
    List<Contact> contacts = [
      SELECT Id, Email, Description
      FROM Contact
      WHERE AccountId IN :accountIds
    ];
    for (Contact Con : contacts) {
      con.description = 'Belongs to High Priority';
    }
    update contacts;
    System.enqueueJob(new SendNotificationEmails(contacts));
  }
}