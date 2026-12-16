public with sharing class ComboboxDemo {
    
    @AuraEnabled
    public static List<Account> getAccounts(){
        List<Account> accList = [SELECT Id, Name From Account order by Name];
        return accList;
    }
}