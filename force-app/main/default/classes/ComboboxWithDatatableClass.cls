public with sharing class ComboboxWithDatatableClass {
    
    @AuraEnabled
    public static List<Account> getAccountsForCombobox(){
        List<Account> lstAccount = [SELECT Id, Name FROM Account];
        return lstAccount;
    }

    @AuraEnabled
    public static List<Contact> getContacts(String SelectedAccountId){
        if(String.isBlank(SelectedAccountId)){
            return new List<Contact>();
        }
        List<Contact> lstContact = [SELECT Id, Name, Email, AccountId FROM Contact WHERE AccountId =: SelectedAccountId];
        return lstContact;
    }
}