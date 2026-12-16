public class ContactTriggerHelper {
    public static void UpdateCount(List<Contact> contactList){
        Set<Id> AccountIdsSet = new Set<Id>();
        for(Contact con : contactList){
            if(con.AccountId != null){
                AccountIdsSet.add(con.AccountId);
            }
            Map<Id, Account> accountMap = new Map<Id, Account>();
            List<Contact> conList = [Select id, Name, AccountId from Contact where AccountId IN : AccountIdsSet];
            for(Contact c : conList){
                if(!accountMap.containsKey(c.AccountId)){
                    accountMap.put(c.AccountId, new Account(Id=c.AccountId, number_of_contacts__c = 1));
                }else{
                    Account tempAccount = accountMap.get(c.AccountId);
                    tempAccount.number_of_contacts__c += 1;
                    accountMap.put(c.AccountId, tempAccount);
                }
            }
            try{
               update accountMap.values(); 
            }
            catch(System.Exception ex){
            	transactionLogHandler.doHandleException(ex, 'ContactTrigger');
            }   
        }
    }
    
    public static void checkduplicate(List<contact> ContactList){
        Set<String> NewEmailSet = new Set<String>();
        Set<String> ExistingEmailSet = new Set<String>();
        /*if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate))
        {
            ContactList = Trigger.New;
        }
        if(Trigger.isAfter && Trigger.isUndelete)
        {
            ContactList = Trigger.New;
        }*/
        //Step 2: add new Emails into the Set..
        for(Contact con : ContactList)
        {
            if(con.Email != null)
            {
                NewEmailSet.add(con.Email);
            }
        }
        //Step 3: Make a SOQL on Existing Contact Records to get the Duplicate Records
        List<contact> ExistingContactList = [Select id, Email From Contact where Email in: NewEmailSet and Email != null];
        for(Contact con : ExistingContactList)
        {
            ExistingEmailSet.add(con.Email);
        }
        
        //step 4:
        for(Contact con : ContactList) //the list we are inserting or updating..
        {
            if(ExistingEmailSet.contains(con.Email))
            {
                con.Email.addError('message from Contact Trigger Helper Duplicate Email is not Allowed..');            
            }
            else
            {
                ExistingEmailSet.add(con.Email);
                
                //this we are checking Let suppose we are entering Bulk/Multiple records from Executive anonymous window with same Email Field or any other duplicate value..
                
                /*Contact con = new Contact(LastName='Duplicate', email='abhishek.kasera@ksolves.com');
				Contact con1 = new Contact(LastName='Duplicate Second', email='abhishek.kasera@ksolves.com');
				List<Contact> ContactList = new List<contact>{con, con1};
				insert ContactList; */
            }
        }
    }
    
    public static void countContact(Map<Id, Contact> newRecordsMap){
        /*
        * Key - RecordId
        * value - Record 
        * KeySet() - Set<Key> = Set<Id>  
        * values() = List<Value> = List<Contact>
        */
        Set<Id> AccountIdsSet = new Set<Id>();
        for(Contact con : newRecordsMap.values()){
            if(con.AccountId <> null){
                AccountIdsSet.add(con.AccountId);
            }
        }
        
       
        /*
        //Solution 1: Inner Query..
        //This will fail if we have more than 50k records as SOQL cant give more than 50K records.
        List<Account> accountList = new List<Account>();
        accountList = [SELECT Id, (SELECT Id FROM Contacts) FROM Account WHERE Id IN: AccountIdsSet];//50K
        for(Account acc : accountList){
            List<Contact> conList = acc.Contacts;
            if(conlist != null){
                Integer size = conList.size();
                acc.Number_of_Contacts__c = size;
            }
        }
        update accountList;
        //This will fail if we have more than 50k records as SOQL cant give more than 50K records.
*/        
        
        
        //Solution2: Aggregate Query - SUM, COUNT, MIN, MAX, AVG
        List<AggregateResult> aggregateList = [SELECT count(id) totalContact, AccountId FROM Contact WHERE AccountId IN :AccountIdsSet group by AccountId];
        System.debug('aggregateList ' + aggregateList);
        List<Account> AccountListToUpdate = new List<Account>();
        for(AggregateResult ag : aggregateList){
            String accountId = (String)ag.get('AccountId');
//in case alias is not given then Integer totalContact = (Integer)ag.get('expr0');
            Integer totalContact = (Integer)ag.get('totalContact');
            
            Account accountRecord = new Account();
            accountRecord.Id = accountId;
            accountRecord.Number_of_Contacts__c = totalContact;
            AccountListToUpdate.add(accountRecord);
        }
        update AccountListToUpdate;
    }
}