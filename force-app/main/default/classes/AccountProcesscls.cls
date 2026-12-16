public with sharing class AccountProcesscls {
    @InvocableMethod(label='Insert Contacts' description='Insert the Contacts on Account Insert')
    Public static List<Contact> insertContacts(list<Account> accounts){
        List<Contact> contactList = new List<Contact>();
        for(Account accountobj : accounts){
            Contact contobj = new Contact();
            contobj.lastName = accountobj.Name;
            contobj.AccountId = accountobj.Id;
            contactList.add(contobj);
        }
        insert contactList;
        return contactList; 
    }
}