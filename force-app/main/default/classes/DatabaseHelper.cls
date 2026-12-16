public class DatabaseHelper {
    
    public static void GetCaseRecords(){
        List<Case> lstCases = [SELECT Id, casenumber, status, priority, type, reason, subject from case limit 5];
        
        for(Case cs : lstCases){
            System.debug('Case Record is ' + cs);
        }
    } 
        
    public static void SearchContacts(String SearchText){
        if(searchText != null || SearchText != ''){
            String ContactsQuery = 'SELECT Id, FirstName, LastName, Email, Title, Phone, Fax FROM Contact ';
            if(Pattern.matches('[a-zA-Z0-9.+_-]+@[a-zA-Z.-]+.[a-zA-Z]{2,4}', searchText)){
                ContactsQuery += 'Where Email=:searchText';
            }
            else{
                ContactsQuery += 'Where LastName=:searchText';
            }
            List<Contact> lstContacts = Database.Query(ContactsQuery);
            if(!lstContacts.isEmpty()){
                for(Contact con : lstContacts){
                    System.debug('CON ' + con);
                }
            }
        }
    }
    
    public static void GetPositionsByLocation(String CityName){
        if(CityName != null || CityName != ''){
            String PosQuery = 'SELECT Id, Name, Hiring_Manager__c, Max_Pay__c, Min_Pay__c, Location__c FROM Position__c ' +
                'WHERE Location__c =:CityName';
            
            List<Position__c> lstPosition = Database.Query(PosQuery);
            if(!lstPosition.isEmpty()){
                For(Position__c pos : lstPosition){
                    System.debug('Position ' + pos);
                }
            }
        }
    }
    
    public static void GetAllPositionsByOffset(){
        List<Position__c> lstPositions = [SELECT Id, Name, Location__c,  Max_pay__c, Min_Pay__C, CreatedDate
                                          FROM Position__C order by CreatedDate desc OFFSET 5];
        if(!lstPositions.isEmpty()){
            for(Position__c pos : lstPositions){
                System.debug('Record ' + Pos);
            }
        }
    }
    
    public static void SearchAccounts(string searchText){
        if(searchText != null && searchText != ''){
            searchText += '%';
            List<Account> lstAccounts = [SELECT Id, Name, Rating, Industry, AnnualRevenue, Active__c FROM Account WHERE Name Like :searchText];
            System.debug('Collection size is: ' + lstAccounts.size());
            for(Account acc : lstAccounts){
                System.debug('Account record is>. ' + acc);
            }   
        }
    }
    
    public static void GetRecordsCount(){
        //Static SOQL Query
        Integer recordsCount = [SELECT Count() FROM Account];
        System.debug('Account Records Count is.. ' + recordsCount);
        
        //Dynamic SOQL Query
        string accountsQuery = 'SELECT Count() FROM Account';
        integer AccountRecordsCount = Database.CountQuery(accountsQuery);
        System.debug('Records Count is... ' + AccountRecordsCount);
        
        //Number of SOQL Queries used in the Transaction
        System.debug('Number of SOQL Queries used ' + System.Limits.getQueries());
        System.debug('CPU cycle Time used.. ' + System.Limits.getCPUTime());
        System.debug('Number of Records Retrieved..' + System.Limits.getQueryRows());
        System.debug('Number of DML statements Used ' + System.Limits.getDmlStatements());
    }
    
    public static void searchLeadRecords(String searchText){
        if(searchText != null && searchText != ''){
            String leadRecordsQuery = 'SELECT Id, FirstName, Lastname, email, phone, fax from lead ';
            //if(Pattern.matches('^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$', searchText)) 
            if(Pattern.matches('^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$', searchText)){
                leadRecordsQuery += 'Where Email =:searchText';
                System.debug('Input is an Email');
            }else{
                leadRecordsQuery += 'Where lastName =:searchText';
                System.debug('Input is a String');
            }
            List<Lead> lstLeads = Database.Query(leadRecordsQuery);
            System.debug('Collection Size is ' + lstLeads.size());
            
            for(Lead ld : lstLeads){
                System.debug('Lead Record is ' + ld);
            }
        }
    }
    
    public static void GetBankingContacts(){
        Map<Id, Account> mapAccounts = new Map<Id, Account>([Select Id, Name, Industry from Account Where Industry = 'Banking']);
        
        if(!mapAccounts.isEmpty()){
            for(Contact con : [SELECT Id, firstname, lastname, email, title, phone, fax, accountid from Contact
                               WHERE accountid IN : mapAccounts.keySet()]){
                 System.debug('Contact Record ' + con);                                    
           }
        }
    }

	public static void GetCaseDetails(String caseRecordNumber){
        if(caseRecordNumber != null || caseRecordNumber != ''){
            List<Case> lstCases = [SELECT Id, CaseNumber, Status, Priority, type, reason, origin, subject, 
                                   Contact.FirstName, Contact.LastName, Contact.Email, 
                                   Contact.Account.Name, Contact.Account.Rating, Contact.Account.AnnualRevenue,
                                   Contact.Account.Owner.FirstName, Contact.Account.Owner.LastName,
                                   Contact.Account.Owner.Profile.Name, Contact.Account.Owner.Profile.UserLicense.Name FROM Case 
                                  	WHERE CaseNumber=:caseRecordNumber];
            
            System.debug('Number of SOQL Queries used ' + System.Limits.getQueries());
            
            for(Case cs : lstCases){
                System.debug('Case Record is ' + cs);
                System.debug('Case Number is ' + cs.CaseNumber);
                System.debug('Case Contact First Name is ' + cs.Contact.FirstName);
                System.debug('Case Contact Account Name is ' + cs.Contact.Account.Name);
                System.debug('Case Contact Account Owner Details is ' + cs.Contact.Account.Owner.FirstName + ' -> ' + cs.Contact.Account.Owner.Profile.Name);
                System.debug('Case Contact Account Owner License Details is ' + cs.Contact.Account.Owner.Profile.UserLicense.Name);
            }
        }
    }
}