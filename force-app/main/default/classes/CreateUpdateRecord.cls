public class CreateUpdateRecord {
  @AuraEnabled
  public static List<Account> createRecord(
    String AccountName,
    String AccountIndustry
  ) {
    List<Account> accList = new List<Account>();
    if (AccountName != null) {
      Account acc = new Account();
      acc.Name = AccountName;
      acc.Industry = AccountIndustry;

      accList.add(acc);
    }
    if (!accList.isEmpty()) {
      System.debug('Account List in Apex Controller ' + accList);
      insert accList;
      return accList;
    }
    return null;
  }

  @AuraEnabled
  public static List<Account> updateRecord(
    String accountId,
    String accountName,
    String accountIndustry
  ) {
    List<Account> UpdatedAccountList = new List<Account>();

    if (accountId != null) {
      Account accObj = new Account();
      accObj.Id = accountId;
      accObj.Name = accountName;
      accObj.Industry = accountIndustry;

      UpdatedAccountList.add(accObj);
    }
    if (!UpdatedAccountList.isEmpty()) {
      update UpdatedAccountList;
      return UpdatedAccountList;
    }
    return null;
  }
}