public class GetChild {
  @AuraEnabled
  public static List<Account> getContactDetails() {
    List<Account> lstAccount = [
      SELECT Id, Name, (SELECT Name, FirstName, LastName FROM Contacts)
      FROM Account
    ];

    if (!lstAccount.isEmpty()) {
      return lstAccount;
    } 
    return null;
  }
}