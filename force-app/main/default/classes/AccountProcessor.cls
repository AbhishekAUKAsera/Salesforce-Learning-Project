public with sharing class AccountProcessor {
  @future
  public static void updateAccountRevenue(Set<Id> accountIds) {
    List<Account> accountsToUpdate = new List<Account>();

    for (Account acc : [
      SELECT Id, AnnualRevenue
      FROM Account
      WHERE Id IN :accountIds
    ]) {
      Double newRevenue = calculateNewRevenue(acc);
      acc.AnnualRevenue = newRevenue;

      accountsToUpdate.add(acc);
    }

    if (!accountsToUpdate.isEmpty()) {
        update accountsToUpdate;
    }
  }

  private static Double calculateNewRevenue(Account acc) {
    return acc.AnnualRevenue != null ? acc.AnnualRevenue * 1.1 : 0;
  }
}