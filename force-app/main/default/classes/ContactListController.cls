public class ContactListController {
	@AuraEnabled
    Public static List<Contact> getContactList(String accountId)
    {
        list<contact> contactList = [Select id, FirstName, AccountId, LastName, name, Email, phone from Contact where Email != null and AccountId =: accountId];
        return contactList;
    }
    
    @AuraEnabled
    Public static Contact createContact(Contact con, Id AccountId)
    {
        con.AccountId = AccountId;
        insert con;
        return con;
    }
}