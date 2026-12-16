public with sharing class ContactInsertClass {
    @AuraEnabled
    public static Contact insertContact(string parentAccountId,string firstName1,string lastName1, 
        String email)
    {
        Contact con = new Contact();
        con.firstName = firstName1;
        con.lastName = lastName1;
        con.email = email;
        con.AccountId = parentAccountId;

        insert con;
        return con;
    }
}