@isTest
private class VFSearchRecordsControllerTest {

    static testmethod void TestSearchController(){
        VFSearchRecordsController searchController = new VFSearchRecordsController();
        searchController.searchText='Test';
        searchController.SearchAccountRecords();
        CreateAccounts();
    }
    public static void CreateAccounts(){
        List<Account> lstAccounts = new List<Account>();
        
        for(integer counter = 1; counter < = 50; Counter++){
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
            //acc.Shared_Record_To_User__c = CreateUserRecord();
            acc.AnnualRevenue = 5100000;
            lstAccounts.add(acc);
        }
        if(!lstAccounts.isEmpty()){
            insert lstAccounts;
            
        }
    }
}