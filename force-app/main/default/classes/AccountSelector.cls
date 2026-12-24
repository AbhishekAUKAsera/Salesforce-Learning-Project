/******************************************************************************
* Author: Dhanik Lal Sahni - SalesforceCodex.com
* Date: Oct 8, 2019
* Descpription: Static Data Selector
*/

public class AccountSelector {
    
    @AuraEnabled(cacheable=true)
	public static List<Account> getAccount()
    {
        return [Select Id, Name, Website, Phone, Email__c from Account where BillingStreet!=null];
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> getById(string acctid)
    {
        return [Select Id,Name,BillingStreet,BillingCity,BillingState,BillingPostalCode,BillingCountry from Account where id=:acctid];
    }
}