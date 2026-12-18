public class AccountTriggerHelper {
    public static void UpdateAccountShippingAddress(List<Account> accList){
        for(Account acc : accList){
            if(acc.ShippingStreet == null || acc.ShippingCity == null || acc.ShippingCountry == null || acc.ShippingPostalCode == null || acc.ShippingState == null){
                acc.ShippingStreet = acc.BillingStreet;
                acc.ShippingCity = acc.BillingCity;
                acc.ShippingCountry = acc.BillingCountry;
                acc.ShippingPostalCode = acc.BillingPostalCode;
                acc.ShippingState = acc.BillingState;   
            }
        }
    }
    
    public static void checkDuplicateAccount(List<Account> newRecords){
        Set<string> accountNameSet = new Set<String>();
        Set<String> accountRatingSet = new Set<String>();
        for(Account acc : newRecords){
            accountNameSet.Add(acc.Name);
            accountRatingSet.Add(acc.Rating);
        }
         List<Account> ExistingAccountsList = [SELECT Id, Name, Rating FROM Account WHERE Name IN: accountNameSet AND Rating IN:accountRatingSet
                                                  AND Id NOT IN : newRecords LIMIT 50000];
        for(Account accnew : newRecords){
           for(Account accexis : ExistingAccountsList)
               if(accnew.Name == accexis.Name && accnew.Rating == accexis.Rating){
                //if you use accexis.add error you will get system.finalexception sobject row doesnot allow errors.
                accnew.AddError('Duplicate Account Already Exists With Same Name And Rating as per AccountTriggerHelper.apxc and AccountTrigger.apxt and AccountTriggerHandler');
                accnew.Name.AddError('Duplicate Account Already Exists With Same Name And Rating as per AccountTriggerHelper.apxc and AccountTrigger.apxt and AccountTriggerHandler');
 				accnew.Rating.AddError('Duplicate Account Already Exists With Same Name And Rating as per AccountTriggerHelper.apxc and AccountTrigger.apxt and AccountTriggerHandler');
            }  
        }
    }
}