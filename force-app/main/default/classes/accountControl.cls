public with sharing class accountControl {
  @AuraEnabled(cacheable=true)
  public static List<Account> getAccountList() {
    //return [SELECT Id, Name, Website, Phone FROM Account WITH SECURITY_ENFORCED LIMIT 10];
    List<Account> accList = [
      SELECT Id, Name, Website, Phone
      FROM Account
      LIMIT 10
    ];
    if (!accList.isEmpty()) {
      system.debug('accList ' + accList);
      return accList;
    }
    return null;
  }
  @AuraEnabled(cacheable=true)
  public static Account getSingleAccount() {
    return [
      SELECT Id, Name, Phone, Type
      FROM Account
      WITH SECURITY_ENFORCED
      LIMIT 1
    ];
  }

  @AuraEnabled
  public static string updateAccountDetails(Object AccountData) {
    System.debug('Account Data ' + AccountData);
    //whenever you have to convert from json to specific object type we need to use deserialize method in that case
    List<Account> accountList = (List<Account>) JSON.deserialize(
      JSON.serialize(AccountData),
      List<Account>.class
    );
    System.debug('Account List ' + accountList);
    if (!accountList.isEmpty()) {
      update accountList;
      return 'Success';
    }
    return 'failed';
  }
}