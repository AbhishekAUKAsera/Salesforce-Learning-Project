public with sharing class AccountDetailsService {
    public AccountDetailsService() {

    }

    @AuraEnabled(cacheable=true)
    public static List<Account> fetchAccountDetails(String recordId){
        List<Account> accountList = [Select id, Name, Industry, Rating, AccountNumber,
                                    (Select id, Name, Email, Phone From Contacts)
                                    from Account where id =: recordId];
        return accountList;
    }

    @AuraEnabled(Cacheable=true)
    public static List<Account> getAccounts(){
        List<Account> accountList = [Select id, Name, Industry, Rating, ParentId, Parent.Name, 
        AccountNumber from Account Limit 3];
        return accountList;
    }
}