public class DMLUtility {
    public static void InsertBulkContacts(Integer MaxRecords){
        if(maxRecords > 0){
            List<Contact> lstContact = new List<Contact>();
            for(Integer counter = 1; counter<= MaxRecords; Counter++){
                Contact Con = new Contact();
                
                con.FirstName = 'Neha' + counter;
                con.LastName = String.valueOf(counter);
                con.Email = 'bulkContact' + counter + '@gmail.com';
                con.Title='IT Support';
                con.Department = 'IT';
                con.Phone = '990000990290';
                con.Fax = '00000000000';
                con.MailingStreet = 'Bada Ganpathi chouraya';
                
                lstContact.add(con);
            }
            if(!lstContact.isEmpty()){
                insert lstContact;
            }
        }
    }
    
    public static void RemoveContactsByStartingCharacter(String startingChar){
        if(startingChar != null || startingChar != ''){
            startingChar = startingChar + '%';
            List<contact> ContactToRemoveList = [SELECT Id, FirstName, LastName FROM Contact WHERE LastName Like:startingChar];
            if(!ContactToRemoveList.isEmpty()){
                Database.DeleteResult[] DeletedList = Database.Delete(ContactToRemoveList, False);
            }
        }
    }
    
    public static void RestoreContactsByStartingChar(string startingChar){
        if(startingChar != null && StartingChar != ''){
            startingChar += '%';
            List<Contact> lstContact = [SELECT Id, LastName FROM Contact WHERE LastName LIKE:startingChar AND ISDeleted = true ALL ROWS];
            Database.UndeleteResult[] results = Database.Undelete(lstContact, False);
            System.debug('UNdeleted Results ' + results);
        }
    }
    
    public static void SynchronizeContactDetails(){
        Set<Id> AccountIdSet = new Set<Id>();
        List<Contact> contactsToUpdate = new List<Contact>();
        List<Contact> lstContact = [SELECT Id, AccountId, Phone, Fax FROM Contact WHERE AccountId != null];
        if(!lstContact.isEmpty()){
            for(Contact Con : lstContact){
				AccountIdSet.Add(con.AccountId);                
            }
//Fetching Contact Associated Account Details in Map
            Map<Id, Account> AccountsMap = new Map<Id, Account>([SELECT Id, Name, Phone, Fax FROM Account WHERE
                                                                Id IN : AccountIdSet]);
            for(Contact Con: lstContact){
                //1st Way
                /*con.Phone = AccountsMap.get(con.AccountId).Phone;
                con.Fax = AccountsMap.get(con.AccountId).Fax;*/
                
                //2nd Way
                Account accData = AccountsMap.get(con.AccountId);
                con.Phone = accData.Phone;
                con.Fax = accData.Fax;
                
                contactsToUpdate.add(con);
            }
            if(!contactsToUpdate.isEmpty()){
                Database.Update(contactsToUpdate);
            }
        }
    }
    
    public static void UpsertCaseRecords(){
        List<Case> casesToUpsert = new List<Case>();
        for(Case exisCase : [SELECT Id, Status, Priority, type, reason, Origin FROM Case WHERE Status = 'New']){
            exisCase.Priority = 'High';
            exisCase.Type = 'Mechanical';
            exisCase.Origin = 'Email';
            exisCase.Reason = 'Performance';
            casesToUpsert.add(exisCase);
        }
        Case cs = new Case();
            cs.Status = 'New';
            cs.Priority = 'High';
            cs.Origin = 'Phone';
        	cs.Type = 'Mechanical';
            cs.Reason = 'Performance';
            cs.Subject = 'My Printer is not Working as Expected';
            cs.Description = 'Dear Customer Support, my newly purchased printer is unable to print the documents. Please Resolve ASAP.';
        
        casesToUpsert.add(cs);
        
        if(!casesToUpsert.isEmpty()){
            Database.UpsertResult[] results = Database.Upsert(casesToUpsert, false);
            for(Database.UpsertResult res : results){
                if(res.isSuccess()){
                    if(res.isCreated()){
                        System.debug('Record has been inserted successfully');
                        System.debug('Case Record id is ' + res.getId());
                    }else{
                        System.debug('Record has been updated successfully With id ' + res.getId());
                    }
                }
                else{
                    for(Database.Error err : res.getErrors()){
                        System.debug('error Message is ' + err.getMessage());
                        System.debug('Effected Fields is ' + err.getFields());
                        System.debug('Effected status code is ' + err.getStatusCode());
                    }
                }
            }
        }
        
    }
    
    public static void InsertBulkHRRecords(){
        List<Hiring_Manager__c> hrList = new List<Hiring_Manager__C>();
        for(Integer counter = 1; counter < = 250; counter++){
            Hiring_Manager__C hrRecord = new Hiring_Manager__c();
            	hrRecord.Name = 'DML HR Record - ' + counter;
            	hrRecord.Location__c = 'Mumbai';
            if(counter != 95){
             	hrRecord.Email_Id__c = 'dmlhr'+counter+'@accenture.com';   
            }
            if(counter != 90){
             	hrRecord.Contact_Number__c = '9456682994';  
            }
            
           hrList.add(hrRecord);
        }
        if(!hrList.isEmpty()){
            Database.SaveResult[] results = Database.insert(hrList, false);
            for(Database.SaveResult res : results){
                if(res.isSuccess()){
                    System.debug('Record inserted Successfully');
                    System.debug('Record Id is ' + res.getId());
                    System.debug('Record Id is--------------------');
                }else{
                    Database.Error[] errors = res.getErrors();
                    for(Database.Error err : errors){
                        System.debug('Error Message is ' + err.getMessage());
                        System.debug('Error Status Code ' + err.getStatusCode());
                        System.debug('Effected Fields ' + err.getFields());
                    }
                }
            }
        }
    }
    
    public static void DeleteHRRecords(string startingchar){
        /*if(startingchar != null && startingchar != ''){
            List<Hiring_Manager__c> lstHrs = [SELECT Id, Name FROM Hiring_Manager__c WHERE Name LIKE : startingChar + '%'];
            if(!lstHrs.isEmpty()){
                //Delete lstHrs;
                Database.DeleteResult[] results = Database.Delete(lstHrs, false);
            }
        }*/
        //ONE LINE CODE
        Delete[SELECT Id, Name FROM Hiring_Manager__c WHERE Name LIKE : startingchar + '%'];
    }
    
    public static void RestoreHRRecords(String startingchar){
        if(startingchar != null && startingchar != ''){
            List<Hiring_Manager__c> hrsToRestore = [SELECT Id, Name, isDeleted FROM Hiring_Manager__c WHERE isDeleted=true AND Name Like
                                                    : startingChar + '%' ALL ROWS];
            if(!hrsToRestore.isEmpty()){
               Database.UndeleteResult[] Results =  Database.Undelete(hrsToRestore, false);
            }
        }
    }
    
    public static void UpdateHRRecords(){
        List<Hiring_Manager__c> hrsToUpdate = [SELECT Id, Name, Contact_Number__c, Email_Id__c, Location__c FROM Hiring_Manager__c 
                                               WHERE Name Like 'DML HR Record - %'];
        if(!hrsToUpdate.isEmpty()){
            for(Hiring_Manager__c hr : hrsToUpdate){
                hr.Location__c = 'Chennai';
                hr.Contact_Number__c = '9352260012';
            }
            Update hrsToUpdate;
        }
        
    }
    
    public static void DeactivateUser(String uName){
        if(uName != null && uName != ''){
            User userToDeactivate = [SELECT Id, Username, IsActive FROM User WHERE UserName =: uName AND IsActive=true];
            
            if(userToDeactivate.Id != null){
                userToDeactivate.IsActive = false;
                
                Update userToDeactivate;
            }
        }
    }
    
    public static void MergeAccountrecords(){
        Account TargetAccount = [SELECT Id, name, rating, industry, AnnualRevenue, Active__c, phone, fax FROM Account 
                                 WHERE Name ='WR RuleTestAccount' LIMIT 1];
        
        Account SourceAccount = [SELECT Id, Name, rating, industry, AnnualRevenue, Active__c FROM Account 
                                 WHERE Name = 'Private OWD Test Account' LIMIT 1];
        
        if(targetAccount != null && sourceAccount != null){
            Merge targetAccount sourceAccount;
        }
        
    }
    
}