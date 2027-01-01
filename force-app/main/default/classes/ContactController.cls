public with sharing class ContactController {
  @AuraEnabled(cacheable=true)
  public static List<Contact> getContacts(String accId) {
    try {
      List<Contact> contactList = [
        SELECT Id, AccountId, FirstName, LastName
        FROM CONTACT
        WHERE AccountId = :accId
        WITH SECURITY_ENFORCED
      ];
      return contactList;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }

  @AuraEnabled(cacheable=true)
  public static List<Contact> fetchContact() {
    try {
      List<Contact> ContactList = new List<Contact>();
      ContactList = [
        SELECT id, FirstName, LastName, Phone, Picture__c, Email, LeadSource, AccountId
        FROM Contact
        ORDER BY Name ASC
        LIMIT 10
      ];
      return ContactList;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }
  /*@AuraEnabled(cacheable=true)
    public static List<sobject> getContactList(String name)
    {
        String key = '%' + name + '%';
        String query = 'Select id, Name, email, phone from Contact where Name like : key';
        return Database.query(query);
    }*/

  @AuraEnabled(cacheable=true)
  public static List<Contact> getContactList(String name) {
    if(name != null || name != ''){
      String key = '%' + name + '%';
      String query = 'SELECT Id, Name, FirstName, LastName, Email, Phone FROM Contact WHERE Name LIKE : key';
      return Database.query(query);
    } else {
      return [SELECT Id, Name, FirstName, LastName, Email, Phone FROM Contact];
    }  
  }

  @AuraEnabled(cacheable=true)
  public static List<sobject> getAccountList(String name) {
    String key = '%' + name + '%';
    String query = 'Select Id, Name, Industry, Phone from Account where name like : key';
    return Database.query(query);
  }

  @AuraEnabled(cacheable=true)
  public static List<Contact> getRelatedContactsByFilter(
    Id accountId,
    String key
  ) {
    String query =
      'select Id,Name, Phone, Email from Contact where AccountId=:accountId and Name like \'%' +
      key +
      '%\'';
    return Database.query(query);
  }

  @AuraEnabled(cacheable=true)
  public static List<Contact> getRecentContacts() {
    return [
            SELECT Id, Name, CreatedDate
            FROM Contact
            ORDER BY CreatedDate DESC
            LIMIT 10
        ];
  }
}