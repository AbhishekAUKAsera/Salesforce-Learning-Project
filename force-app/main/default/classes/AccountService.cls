public with sharing class AccountService {
  @AuraEnabled(cacheable=true)
  public static List<Account> getAccounts(String strAccountName) {
    String strkey = '%' + strAccountName + '%';
    List<Account> acclist = [
      SELECT id, Name, AccountNumber
      FROM Account
      WHERE name LIKE :strkey
    ];
    return acclist;
  }

  @auraEnabled
  public static void createAccountContact(AccountWrapper wrapper) {
    System.debug('wrapper ' + wrapper);
    if (wrapper != null) {
      Account act = new Account();
      act.Name = wrapper.Name;
      act.NumberOfEmployees = wrapper.NumberOfEmployees;

      insert act;

      if (wrapper.Contacts != null) {
        for (Contact ct : wrapper.Contacts) {
          ct.AccountId = act.id;
        }
        insert wrapper.Contacts;
      }
    }
  }

  public static Map<Id, Account> getAccountsByIds(Set<Id> AccountIds) {
    Map<Id, Account> accountMap = new Map<Id, Account>(
      [SELECT Id, Name, Industry, Phone FROM Account WHERE Id IN :AccountIds]
    );

    return accountMap;
  }
}