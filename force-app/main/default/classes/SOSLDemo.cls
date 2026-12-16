public class SOSLDemo {

    public static void SoslDemoMethod(){
        List<List<Sobject>> searchList = [FIND 'Devilliers' in ALL FIELDS
                                         RETURNING Account(Id, Name, Rating, Phone),
                                         Contact(Id, Name, FirstName, LastName, Email Limit 2)];
        
        List<Account> accList = new List<Account>();
        List<Contact> conList = new List<Contact>();
        
        accList = (List<Account>)searchList.get(0);
        conList = (List<Contact>)searchList.get(1);
        
        System.debug('ACCList using get Method ' + accList);
        System.debug('CONList using get Method ' + conList);
        
        accList = (List<Account>)searchList[0];
        conList = (List<Contact>)searchList[1];
        
        System.debug('ACCList  ' + accList);
        System.debug('CONList ' + conList);
        
        for(Account acc : accList){
            system.debug('Name acc ' + acc.Name);
        }
        for(Contact con : conList){
            system.debug('Name con ' + con.FirstName + ' ' + con.LastName);
        }
        
        //How to do sosl in query editior
        //FIND {Devilliers} in ALL FIELDS RETURNING Account(Id, Name, Rating, Phone),Contact(Id, Name, FirstName, LastName, Email Limit 2)
        
    }
    
    public static void find(String keyword){
        
        List<List<Sobject>> records = [FIND :keyword IN ALL FIELDS 
                                      RETURNING
                                      Account(Id, Name, Rating, Industry),
                                      Contact(Id, Name, Email),
                                      Opportunity(Id, Name, Amount),
                                      Lead(Id, Name, Email, Company, Phone),
                                      Case(Id, CaseNumber, Subject, Status, Priority),
                                      User(Id, Email, Name, UserName, Title, Department)];
        
        System.debug('SIZE ' + records.Size());
        System.debug('HOW RECORDS LOOK LIKE ' + records);
        List<Account> accountList = records.get(0);
        System.debug('accountList ' + accountList);
        List<Contact> contactList = records.get(1);
        System.debug('contactList ' + contactList);
        List<Opportunity> oppList = records.get(2);
        System.debug('oppList ' + oppList);
        List<Lead> lstLeads = records.get(3);
        System.debug('lstLeads ' + lstLeads);
        List<Case> caseList = records.get(4);
        System.debug('caseList ' + caseList);
        List<User> UserList = records.get(5);
        System.debug('UserList ' + UserList);
        
        
    }
    
    public static void getSOSLResult(){
       /* List<List<Sobject>> SobjectList = [Find 'test' in All Fields returning Account (Id, Name, Rating, Industry, Description, 
                                                                                        Phone WHERE Name = 'Testing Aura component'),
                                          Contact(id, FirstName, LastName)];*/
         List<List<Sobject>> SobjectList = [Find 'test' in All Fields returning Account (Id, Name, Rating, Industry, Description, 
                                                                                        Phone),
                                          Contact(id, FirstName, LastName)];
        System.debug('SobjectList ' + SobjectList);
        
        List<List<Sobject>> SecondList = [Find ' "Salesforce" OR "Sf"' IN ALL FIELDS RETURNING Account(Id, Name, Phone), Contact(Id, Name)];
        System.debug('SecondList ' + SecondList);
        
        List<List<Sobject>> ThirdList =  [Find 'Ayo*' In All FIELDS RETURNING ACCOUNT(Id, Name, Rating, Description), Contact(Id, FirstName, LastName)];
        System.debug('ThirdLIST: ' + ThirdList);
        
        List<List<Sobject>> FourthList = [Find 'Nor?hern' IN ALL FIELDS RETURNING Account(Id, Name, Rating, Industry),
                                        Contact(Id, FirstName, LastName, Email)];
        System.debug('FourthList: ' + FourthList);
        
    }
    
    public static void getSOSLbasedonWord(){
        List<List<Sobject>> records = [FIND '*uni*' IN ALL FIELDS 
                                       RETURNING Account(Id, Name, Rating, Industry), 
                                       Contact(Id, Name, Email), 
                                       Opportunity(Id, Name, Amount), 
                                       Lead, 
                                       Case];
        
        System.debug('RECORDS Size ' + records.size());
        List<Account> accountRecords = records.get(0);
        System.debug('ACCOUNT ' + accountRecords);
        List<Contact> ContactRecords = records.get(1);
        System.debug('CONTACT ' + ContactRecords);
        List<Opportunity> OpportunityRecords = records.get(2);
        System.debug('Opportunity ' + OpportunityRecords);
        List<Lead> lstLeads = records.get(3);
        System.debug('LEAD ' + lstLeads);
        List<Case> lstCases = records.get(4);
        System.debug('LEAD ' + lstCases);
        
    }
}