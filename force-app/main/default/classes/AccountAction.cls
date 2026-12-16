public class AccountAction {
	//https://www.youtube.com/watch?v=vlaS-m5wnOY&list=PL-gW8Fj5TGro_a8irvZUZUKJdEpWIGMB8&index=30
    //This method is been called in Screen_Flow_Calls_Apex_Class_Method
    //23 Call Apex Invocable Method through Screen Flow in Salesforce | Salesforce Training Video Series
    @InvocableMethod
    public static List<Decimal> updateAccRevenue(List<Id> ids){
        List<Decimal> annualRevenueList = new List<Decimal>();
        //Fetching Opportunity Information
        List<Opportunity> oppList = [SELECT AccountId, Amount From Opportunity where Id =: ids[0]];
        
        //Fetching Account Information Related to Opportunity
        List<Account> accList = [SELECT AnnualRevenue From Account where Id =: oppList[0].AccountId];
        
        accList[0].AnnualRevenue = accList[0].AnnualRevenue + oppList[0].Amount;
        
        update accList;
        
        annualRevenueList.add(accList[0].AnnualRevenue);
        
        return annualRevenueList;
    }
    /*
    @InvocableMethod
    public static List<string> updateAccountName(List<Id> ids){
        List<String> accountNames = new List<String>();
        List<Account> accounts = [SELECT Name FROM Account WHERE Id in: ids];
        for(Account account : accounts){
            accountNames.add(account.Name);
        }
        return accountNames;
    }*/
}