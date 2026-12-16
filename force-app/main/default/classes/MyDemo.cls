public class MyDemo {
    //There is one more class for the same SOQLTutorial
    
    //SELECT id, name, rating, format(createddate) from Account - > 03/08/2024, 9:12 pm
    //SELECT id, name, FORMAT(amount), format(lastModifiedDate) FROM Opportunity 
    public static void copyAccountPhoneToContact(){
        List<Contact> conList = [SELECT Id, FirstName, Phone, Account.Phone From Contact
                                WHERE AccountId != null];
        if(!conList.isEmpty()){
            for(Contact con : conList){
                if(con.Phone == null){
                    con.Phone = con.Account.Phone;
                }
            }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
    public static void countContacts(){
        List<Account> accList = [Select id, Name, Number_of_Contacts__c,(Select id, firstName, LastName from Contacts) from Account];
        if(!accList.isEmpty()){
            for(Account acc : accList){
                acc.Number_of_Contacts__c = acc.Contacts.size();
            }
        }
        if(!accList.isEmpty()){
            System.debug(accList);
            update accList;
        }   
    }
    public static void childRelationshipQuery(){
        List<contact> conList = [Select id, FirstName, Lastname, phone, Account.Phone from Contact where AccountId != null];
        
        if(!conList.isEmpty()){
            for(Contact con : conList){
                if(con.Phone == null){
                    con.Phone = con.Account.Phone;
                }
            }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
    public static void createOpponAccount(){
        List<Account> accList = [SELECT Id, Name FROM Account WHERE CreatedDate = THIS_YEAR];
        List<Opportunity> OppToBeCreated = new List<Opportunity>();
        
        if(accList.size()>0){
            for(Account acc :accList){
                Opportunity opp = new Opportunity();
                Opp.Name = acc.Name;
                Opp.CloseDate = System.today();
                opp.StageName = 'Prospecting';
                opp.AccountId = acc.Id;
                
                OppToBeCreated.add(opp);  
            }
        }
        if(OppToBeCreated.size()>0){
            insert OppToBeCreated;
        }
        
    }
    public static void updateAccountPhone(){
        List<Account> accList = [SELECT Id, Name, Phone from Account];
        
        if(!accList.isEmpty()){
            for(Account acc : accList){
                acc.Phone = '1122334455';
            }
        }
        if(!accList.isEmpty()){
            update accList;
        }
        
    }
    //How to Retrieve TYPEOF Fields From a SOQL Query
    public static void useOfTypeOfKeywordSOQL(){
        List<Task> lstTask = [SELECT Id, Subject, Priority, Status, CreatedDate,
                              TYPEOF What
                              WHEN Opportunity THEN CloseDate, Name, StageName, Amount
                              WHEN Account THEN Name, Rating
                              END
                              FROM Task];
        for(Task tsk : lstTask){
            System.debug('Task Id ' + tsk.Id);
            System.debug('Subject ' + tsk.Subject);
            System.debug('Priority: ' + tsk.Priority);
            System.debug('Status: '   + tsk.Status);
            if(tsk.What instanceof Opportunity){
                Opportunity opp = tsk.What;
                System.debug('Opportunity Name: '   + opp.Name);
                System.debug('Opportunity Amount: ' + opp.Amount);
            }else if (tsk.What instanceof Account){
                Account acct = tsk.What;
                System.debug('Account Name: '   + acct.Name);
                System.debug('Account Rating: ' + acct.Rating);
            }
        }
    }
    public static void updateOpps(){
        //1st Method
        List<Opportunity> oppList = [SELECT Id, Name, StageName, CloseDate FROM Opportunity WHERE CreatedDate = Last_Year];
        
        if(!oppList.isEmpty()){
            for(Opportunity opp : oppList){
                if(opp.StageName == 'Closed Won'){
                    opp.Description = 'Opportunity is Closed Won';
                }else if(opp.StageName == 'closed Lost'){
                    opp.Description = 'Opportunity is closed Lost';
                }
            }
        }
        if(!oppList.isEmpty()){
            update oppList; //Here we are updating the same list in which after query we have changed the fields value 
        }
  //************************************************************************************************************************      
        //2nd/II MEthod
        List<Opportunity> oppList1 = new List<Opportunity>() ;
        
        //if(!oppList.isEmpty()){
            for(Opportunity opp : [SELECT Id, Name, StageName, CloseDate FROM Opportunity WHERE CreatedDate = Last_Year]){
                if(opp.StageName == 'Closed Won'){
                    opp.Description = 'Opportunity is Closed Won';
                }else if(opp.StageName == 'closed Lost'){
                    opp.Description = 'Opportunity is closed Lost';
                }
                oppList1.add(opp);
            }
        //}
        if(!oppList1.isEmpty()){
            update oppList1; //Here we are updating the another list in which after query we are adding the data
        }
        
    
    }
    public static void countUsingParentChild(){
        List<Account> accList = [SELECT Id, Name,(SELECT Id, FirstName, LastName FROM Contacts) from Account];
        if(!accList.isEmpty()){
            for(Account acc : accList){
                acc.Number_of_contacts__C = acc.Contacts.Size();
            }
        }
        //updating the same List instead of storing it in another one.
        if(!accList.isEmpty()){
            update accList;
        }
    }
    public static void countTotalSalary(){
        List<Account> accWithEmployees = [SELECT Id, Total_Salary__c, (SELECT Id, Name, Account__c, Salary__c from Employees__r)
                                          from Account];
        if(!accWithEmployees.isEmpty()){
            for(Account acc : accWithEmployees){
                Decimal TotalSal = 0;
                for(Employee__C emp : acc.Employees__r){
                    TotalSal = TotalSal + emp.Salary__c;
                }
                acc.Total_Salary__c = TotalSal;
            }
        }
        if(!accWithEmployees.isEmpty()){
            Update accWithEmployees;
        }
    }
    public static void copyAccountPhoneToEmp(){
        List<Employee__c> empList = [SELECT Id, Phone__c, Account__r.Phone FROM Employee__c];
        if(!empList.isEmpty()){
            for(Employee__c emp : empList){
                if(emp.Phone__c == null){
                    emp.Phone__c = emp.Account__r.Phone;
                }
            }
        }
        if(!empList.isEmpty()){
            Update empList;
        }
    }
    public static void updateContactPhone(){
        List<Account> accList = [SELECT Id, Phone, (SELECT Id, Phone FROM Contacts) FROM Account
                                WHERE CreatedDate = LAST_WEEK];
        List<Contact> conList = new List<Contact>();
        if(!accList.isEmpty()){
            for(Account acc : accList){
                if(acc.Phone != null){
                    for(Contact con : acc.Contacts){
                        Contact conRec = new Contact();
                        conRec.Id = con.Id;
                        conRec.Phone = acc.Phone;
                        conList.add(conRec);
                    }
                }
            }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
    public static void updateContactPhoneUsingMap(){
        
        List<Account> accList = [SELECT Id, Phone FROM Account WHERE Phone != NULL];
        //1st way to Assign value to Map
        Map<Id, Account> accIdToaccountMap = new Map<Id, Account>(accList);
        System.debug('accIdToaccountMap ' + accIdToaccountMap);
        
        //2nd Way to Assign value to Map
        //for(Account acc : accList){
          //  accIdaccountMap.Put(acc.Id, acc);
        //}  
        List<Contact> conList = [SELECT Id, AccountId, Phone from Contact WHERE AccountId IN:accIdToaccountMap.KeySet()];
        List<Contact> contactsToBeUpdated = new List<Contact>();
        if(!conList.isEmpty()){
            for(Contact con : conList){
                if(accIdToaccountMap.containsKey(con.AccountId)){
                    Contact conRecord = new Contact();
                    conRecord.Id = con.Id;
                    conRecord.Phone = accIdToaccountMap.get(con.AccountId).Phone;
                    
                    contactsToBeUpdated.add(conRecord);
                }
            }
        }
        if(!contactsToBeUpdated.isEmpty()){
            update contactsToBeUpdated;
        }
    }
}