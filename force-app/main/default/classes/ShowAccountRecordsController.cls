public class ShowAccountRecordsController {
    Public List<Account> lstAccounts{get; set;}
    
    public ShowAccountRecordsController(){
        
        lstAccounts = new List<Account>();
        
        lstAccounts = [SELECT Id, name, rating, industry, annualrevenue, active__c, 
                       phone, fax, website from account
                      	order by name];
        
    }
}