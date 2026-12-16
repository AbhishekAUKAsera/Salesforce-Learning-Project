@isTest
public class AccountShareHandlerTest {
    static testmethod void TestAccountShareProcess(){
        
        List<Account> lstAccounts = new List<Account>();
        
        for(integer counter = 1; counter < = 5; Counter++){
            Account acc = new Account();
            	acc.Name = 'Test Account - ' + counter;
            	acc.Rating = 'Hot';
            	acc.Industry = 'Banking';
            	acc.Phone = '984538900';
            	acc.Fax = '9937399000';
            	acc.Website = 'https://login.salesforce.com';
            	acc.Active__c = 'Yes';
            	acc.Type = 'prospect';
            	acc.Ownership = 'public';
            	acc.Shared_Record_To_User__c = CreateUserRecord();
            if(counter >= 3){
                acc.AnnualRevenue = 5100000;
            }
            else{
              acc.AnnualRevenue = 4500000;  
            }
            lstAccounts.add(acc);
        }
        if(!lstAccounts.isEmpty()){
            insert lstAccounts;
            AccountShareHandler.afterInsert(lstAccounts);
        }
    }
    
    public static Id CreateUserRecord(){
        User testUser = new User();
        testUser.ProfileId = [SELECT Id from profile where name = 'System Administrator'].Id;
        testUser.FirstName = 'Sample';
        testUser.LastName = 'TestUser';
        testuser.Email = 'testuser@test.com';
        testuser.username = 'testuser@test.com'+System.currentTimeMillis();
        testuser.CompanyName = 'test';
        testuser.Title = 'test Title';
        testuser.Alias = 'samp';
        testuser.TimeZoneSidKey = 'America/Los_Angeles';
        testuser.EmailEncodingKey = 'UTF-8';
        testUser.LanguageLocaleKey = 'en_US';
        testUser.LocaleSidKey = 'en_US';
        
        insert testUser;
        return testUser.Id;
    }
}