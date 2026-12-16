public class DatabaseUtility {
    
    public static void GetContactsByIndustry(String IndustryName){
        if(IndustryName != null && IndustryName != ''){
            Map<Id, Account> mapAccounts = new Map<Id, Account>([SELECT Id, Name, Industry FROM Account WHERE
                                                                 Industry =: IndustryName]);
            System.debug('Based on Industry Account Map collection ' + mapAccounts);
            
            if(!mapAccounts.KeySet().isEmpty()){
                List<contact> lstContacts = [SELECT Id, FirstName, LastName, Email, Phone, Fax, AccountId, Account.Name
                                             FROM Contact WHERE AccountId IN : mapAccounts.KeySet()];
                
                if(!lstContacts.isEmpty()){
                    System.debug('Collection Size: ' + lstContacts.size());
                    for(Contact con : lstContacts){
                        System.debug('Associated Account Name -> ' + con.Account.Name +  ' every contact record=> ' + con);
                    }
                }
                
            }
        }
    }
    
    public static void GetHrsByLocation(String CityName){
        if(CityName != null || CityName != ''){
            String HrsQuery = 'SELECT Id, Name, Contact_Number__c, Email_Id__c, Location__c, Positions_under_HR__c ' +
                ' FROM Hiring_Manager__c WHERE Location__c =: CityName ';
            List<Hiring_manager__c> lstHrs = Database.Query(HrsQuery);
            
            if(!lstHrs.isEmpty()){
                for(Hiring_manager__C hr : lstHrs){
                    System.debug('HR Data ' + hr);
                }
            }
        }  
    }
    
    public static void GetLeadRecordsBySearchText(String searchText){
        if(searchText != null && searchText != ''){
            String leadsQuery = 'SELECT Id, FirstName, LastName, Email, Status, Company, Phone FROM Lead WHERE ';
            if(pattern.Matches('[a-zA-Z0-9.+_-]+@[a-zA-Z.-]+.[a-zA-Z]{2,4}', searchText)){
                leadsQuery += ' email=:searchText ';
                System.debug('LEADS Query  ' + leadsQuery);
            }
            else{
                searchText += '%';
                leadsQuery += ' lastName Like: searchText order by LastName ';
                System.debug('LEADS Query1  ' + leadsQuery);
            }
            List<Lead> lstLeads = Database.Query(leadsQuery);
            System.debug('Leads List ' + lstleads);
            
            if(!lstLeads.isEmpty()){
                for(Lead ld : lstLeads){
                    System.debug('Lead Record ' + ld);
                }
            }
        }
    }
    
    public static void GetAccountIndustryWithRecordsCount(){
        AggregateResult[] aggResult = [SELECT Industry, Count(id) RecordsCount FROM Account Group by Industry Having
                                       Count(id) >= 2];
        System.debug('Collection Size ' + aggResult.Size());
        
        for(AggregateResult res : aggResult){
            System.debug('Industry Name..: ' + res.get('Industry') + '-->Count ' + res.get('RecordsCount'));
        }
    }
    
    public static void GetDuplicateAccounts(){
        AggregateResult [] results = [SELECT name, Count(id)recordsCount FROM Account Group By Name Having
                                      Count(id) > 1];
        System.debug('Duplicate Account Result ' + results.Size());
        for(AggregateResult agg : results){
            system.debug('Name -> ' + agg.get('name') + ' Total Records -> ' + agg.get('recordsCount'));
        }
    }
    
    public static void GetCaseAndRelatedParentDetails(String CsNumber){
        if(CsNumber != Null && CsNumber != ''){
            List<Case> lstCases = [SELECT Id, CaseNumber, Priority, Status, Origin, Contact.FirstName, Contact.Email,
                                   Contact.Account.Name, Contact.Account.Industry, Contact.Account.Owner.Email, Contact.Account.Owner.Profile.Name
                                   FROM Case WHERE CaseNumber =: CsNumber];
            if(!lstCases.isEmpty()){
                for(Case cs : lstCases){
                    System.debug('Case Record is... ' + cs);
                    System.debug('Contact email Id.. ' + cs.Contact.Email);
                    System.debug('Account Name... ' + cs.Contact.Account.Name);
                    System.debug('Owner Details.. ' + cs.Contact.Account.Owner.Email);
                    System.debug('Profile Name.. ' + cs.Contact.Account.Owner.Profile.Name);
                }
            }
        }
    }
    
    public static void GetParentAndChildRecordsByName(String AccountName){
        if(accountName != null && accountName != ''){
            List<Account> lstAccounts = [SELECT Id, Name, Rating, Industry, AnnualRevenue, Active__c, Phone, Fax,
                                         (SELECT Id, FirstName, LastName, Email, Phone, Fax FROM Contacts),
                                         (SELECT Id, Name, Amount, StageName FROM Opportunities),
                                         (SELECT Id, CaseNumber, Priority, Status, Origin FROM Cases)
                                         FROM Account WHERE Name =: AccountName];
            System.debug('Collection Size is : ' + lstAccounts.Size());
            if(!lstAccounts.isEmpty()){
                for(Account acc : lstAccounts){
                    System.debug('Account Record is : ' + acc);
                    System.debug('Number of Related Contacts ' + acc.Contacts.Size());
                    for(Contact con : acc.Contacts){
                        System.debug('Related Contact Records are: ' + con);
                    }
                    system.debug('Number of Related Cases ' + acc.Cases.Size());
                    for(Case cas : acc.Cases){
                        System.debug('Related Case Records are ' + cas);
                    }
                    for(Opportunity opp : acc.Opportunities){
                        System.debug('Number of Related Opportunities ' + acc.Opportunities.size());
                        System.debug('Related Opportunity Records are ' + Opp);
                    }
                }
            }
        }
    }
    
    Public static void GetPositionDetails(){
        Map<Id, Position__c> mapPositions = new Map<Id, Position__c>([SELECT Id, Name, Position_Name__c, Hiring_Manager__c, Location__c,
                                                                      Max_Pay__c, Min_Pay__c, Open_Date__c FROM Position__c]);
        System.debug('MAp Collection ' + mapPositions);
        if(!mapPositions.isEmpty()){
            for(Id recordId : mapPositions.keySet()){
                System.debug('Position Record ID ' + recordId + '--> Record --> ' + mapPositions.get(recordId));
                Position__c pos = mapPositions.get(recordId);
                System.debug('Position Name ' + pos.Name + '--> Name --> ' + pos.Position_Name__c);    
            }
            for(Position__c p : mapPositions.values()){
                System.debug('Position record is ' + p);
            }
        }
    }
    
    public static void GetRecordsByLimits(Integer LimitValue, Integer offsetValue){
        List<Account> lstAccounts = [SELECT Id, Name, Rating, Industry, AnnualRevenue FROM Account
                                     Order By Name Limit : LimitValue Offset:offsetValue];
        if(!lstAccounts.isEmpty()){
            for(Account acc : lstAccounts){
                System.debug('Record is : ' + acc);
            }
        }
    }
}