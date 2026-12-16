public with sharing class GetContactOpportunityDetails {
  @AuraEnabled
  public static List<Account> getChildDetails(String recId) {
    List<Account> accList = [
      SELECT
        Id,
        (SELECT Id, Name FROM Contacts),
        (SELECT Id, Name FROM Opportunities)
      FROM Account
      WHERE Id = :recId
    ];

    System.debug('Account List ' + accList);

    if (!accList.isEmpty()) {
      return accList;
    }
    return null;
  }
}