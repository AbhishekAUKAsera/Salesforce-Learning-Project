@RestResource(urlMapping = '/accountmgmt/')
global class AccountMgmt {
    @httpget
    global static List<AccountWrapper> getTopAccounts(){
        Map<String, String> paramsMap = RestContext.request.params; //Here it will give parameter of webservice..
        Set<Id> accountIdSet = new Set<Id>();
        List<AccountWrapper> lstWrapper = new List<AccountWrapper>();

        String accIndustry = paramsMap.get('industry');
        List<Account> accList = [Select id, Name, Industry, Rating, AnnualRevenue from Account where AnnualRevenue != null and Industry
                                 =: accIndustry order by AnnualRevenue desc Limit 10];
        for(Account acc : accList){
            accountIdSet.add(acc.Id);
        }
        List<contact> conList = [Select id, lastname, firstname, email from Contact where Accountid in : accountIdSet];
        List<Case> caseList = [Select Id, CaseNumber, Priority, Subject from Case where Accountid in : accountIdSet];
        
        AccountWrapper accWrapper = new AccountWrapper();
        accWrapper.accList = accList;
        accWrapper.conList = conList;
        accWrapper.caseList = caseList;
        
        lstWrapper.add(accWrapper);
        
        return lstWrapper;
    }
   /* 
    @httpPost
    global static string createAccount(string accName, string accRating, String AccIndustry){
        Account acc = new Account();
        acc.Name = accName;
        acc.Rating = accRating;
        acc.Industry = AccIndustry;
        try{
           insert acc;
            return 'Account Inserted Successfully';
        }
        catch(exception ex){
            return ex.getMessage();
        }
    }
    */
    @httpPost 
    global static String createAccountAndContact(AccountInformation information){
        Account accRecord = information.accountRecord;
        Contact conRecord = information.contactRecord;
        try{
            insert accRecord;
            conRecord.AccountId = accRecord.Id;
            insert conRecord;
            return 'Account and Contact Created successfully';
        }
        catch(Exception ex){
            System.debug(ex.getMessage());
            return ex.getMessage();
        }
    }
    
    @httpdelete
    global static string deleteAccount(){
        Map<String, String> paramsMap = RestContext.request.params; //Here it will give parameter of webservice..
        String accountId = paramsMap.get('accId');
        List<Account> accList = [Select id from Account where id =: accountId];
        if(!accList.isEmpty()){
            try{
                delete accList;
                return 'Record Deleted successFully';
            }
            catch(exception ex){
                return ex.getMessage();
            }
        }else{
            return 'Record not found';
        }
    }

    global class AccountWrapper{
        global List<Account> accList;
        global List<Contact> conList;
        global List<case> caseList;
    }

    //Here with this we can pass any number of fields here in this case..
    global class AccountInformation{
        global  Account accountRecord {get;set;} //When some third Party System will set the variable then in that case we use 
        //getter and setter in apex class..
        global Contact contactRecord {get;set;}
    }
}