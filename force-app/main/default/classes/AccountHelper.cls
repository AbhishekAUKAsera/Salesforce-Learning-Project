public with sharing class AccountHelper {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountList(){
       return [Select Id, Name, Type, Rating, Phone, Website, AnnualRevenue from Account ORDER BY NAME];
    }
    
    public void CreateAccountRecord(){
        Account acc = new Account();
        acc.Name = 'Indane Cooking Gas';
        acc.Rating  = 'Hot';
        acc.Industry = 'Energy';
        acc.AnnualRevenue = 63733930;
        acc.Type = 'Prospect';
        acc.Ownership = 'Public';
        acc.Phone = '7363899301';
        acc.Fax = '9538292922';
        acc.Website = 'https://iocl.com/pages/indane-cooking-gas-overview';
        acc.Active__c = 'Yes';
        acc.CustomerPriority__c = 'High';
        
        insert acc;
        
        if(acc.Id != null){
            System.debug('Account Created with Id ' + acc.Id);
        }
    }
}