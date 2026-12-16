public class AccountContactController {
  private ApexPages.StandardController stdCtrl { get; set; }
  public List<Contact> Contacts { get; set; }
  public String contIdChosen { get; set; }
  List<String> fieldNames { get; set; }

  public AccountContactController(ApexPages.StandardController controller) {
    fieldNames = new List<String>();
    fieldNames.Add('Rating');
    System.debug('stdCtrl..: ' + stdCtrl); //null
    stdCtrl = controller;
    stdCtrl.addFields(fieldNames);
    System.debug('stdCtrl after assignment..: ' + stdCtrl); //ApexPages.StandardController[Account]
    System.debug('stdCtrl.getId()..: ' + stdCtrl.getId()); //stdCtrl.getId()..: 0016g00001bW9Yv
    System.debug('stdController.getRecord()..: ' + stdCtrl.getRecord());
    System.debug('stdController.getRecord()..: ' + controller.getRecord());

    SetupContacts();
  }

  private void SetupContacts() {
    contacts = [
      SELECT id, firstName, LastName, Email, Phone, AccountId
      FROM contact
      WHERE AccountId = :stdCtrl.getId()
    ];
  }

  public PageReference DeleteContact() {
    Contact toDel = new Contact(id = contIdChosen);
    delete toDel;
    SetupContacts();
    return null;
  }

  @AuraEnabled(cacheable=true)
  public static String getAccountWithContacts(Id accountId) {
    Account account = [
      SELECT Id, Name, Industry
      FROM Account
      WHERE Id = :accountId
      LIMIT 1
    ];

    List<Contact> contacts = [
      SELECT Id, FirstName, LastName, Email
      FROM Contact
      WHERE AccountId = :accountId
    ];

    AccountContactWrapper wrapper = new AccountContactWrapper(
      account,
      contacts
    );
    String jsonResponse = JSON.serialize(wrapper);

    return jsonResponse;
  }

  //https://youtu.be/SBhKpdanNvs?list=PLSWzWO4OqYAoXiLpNOYcctXdoAwcxJynH
  @AuraEnabled(cacheable=true)
  public static List<Account> GetAllAccountsWithContacts() {
    return [
      SELECT
        Id,
        Name,
        Phone,
        Website,
        (SELECT Id, Name, Phone, Email FROM Contacts)
      FROM Account
      LIMIT 10
    ];
  }

  public class AccountContactWrapper {
    public Account account;
    public List<Contact> contacts;

    public AccountContactWrapper(Account account, List<Contact> contacts) {
      this.account = account;
      this.contacts = contacts;
    }
  }

  @AuraEnabled(cacheable=true)
  public static List<Contact> fetchAccountContactRecords(String accountId) {
      try{
            if(!string.isBlank(accountId)){
              List<Contact> contactRecords = [SELECT Id, Name, Title, Email, Phone from Contact WHERE AccountId =: accountId LIMIT 10];
              return contactRecords;
            }
            return null;
      }catch(Exception e){
        throw new AuraHandledException(e.getMessage());
      }
  }
}