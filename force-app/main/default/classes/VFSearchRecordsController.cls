public class VFSearchRecordsController {
    public string searchText{get; set;}
    public List<Account> lstAccounts{get;set;}
    
    public void SearchAccountRecords(){
        lstAccounts = new List<Account>();
        if(searchText != null && searchText != ''){
            lstAccounts = [SELECT Id, name, rating, industry, annualrevenue, phone, fax, type, ownership, active__c
                          from Account where name like : searchText + '%'];
        }
    }
}