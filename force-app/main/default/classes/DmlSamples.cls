public class DmlSamples {

    /* This method accepts a collection of lead records and 
      creates a task for the owner(s) of any leads that were 
      created as new, that is, not updated as a result of the upsert
      operation */
    public static List<Database.UpsertResult> upsertLeads(List<Lead> leads){
        /* Perform the upsert. In this case the unique identifier for the
         insert or update decision is the Salesforce record ID. If the 
         record ID is null the row will be inserted, otherwise an update
         will be attempted. */
        List<Database.UpsertResult> uResults = Database.Upsert(leads, false);
        List<Task> tasks = new List<Task>();
        for(Database.UpsertResult result : uResults){
            if(result.isSuccess() && result.isCreated()){
                tasks.add(new Task(Subject='Follow-up', WhoId = result.getId()));
            }
        }
        Database.Insert(tasks);
        
        return uResults;
    }
    
    public void upsertExample(){
        Opportunity opp = [SELECT Id, Name, AccountId, 
                          (SELECT Id, pricebookEntry.product2Id, pricebookEntry.Name FROM OpportunityLineItems)
                          FROM Opportunity WHERE HasOpportunityLineItem = true
                          LIMIT 1];
        Asset[] assets = new Asset[]{};
        for(OpportunityLineItem lineitem : opp.OpportunityLineItems){
            Asset asset = new Asset(Name=lineitem.pricebookEntry.Name, Line_Item_Id__c=lineitem.Id, AccountId=opp.AccountId, product2Id=lineitem.pricebookEntry.product2Id);
            assets.add(asset);
        }
        try{
           upsert assets Line_Item_Id__c;
        }catch(DmlException e){
            System.debug(e.getMessage());
        }
    }
    
    public static void MergingExample(){
        List<Account> ls = new List<Account>{new Account(name='Phillip Morris'), new Account(name='Morne Morkel')};
            insert ls;
        
        Account mainAcct = [SELECT Id, Name FROM Account WHERE Name ='Phillip Morris' LIMIT 1];
        Account dupAcct = [SELECT Id, Name FROM Account WHERE Name = 'Morne Morkel' LIMIT 1];
        
        Contact con = new Contact(FirstName='Albie', LastName='Morkel');
        con.AccountId = dupAcct.Id;
        insert con;
        
        try{
            merge mainAcct dupAcct;
        }catch(DmlException e){
            System.debug('An Unexpected Error has Occurred: ' + e.getMessage());
        }
        mainAcct = [SELECT Id, Name, (SELECT FirstName, LastName FROM Contacts) FROM Account WHERE Name = 'Phillip Morris' LIMIT 1];
        System.assert(mainAcct.getSObjects('Contacts').size() > 0);
        System.assertEquals('Albie', mainAcct.getSobjects('Contacts')[0].get('FirstName'));
        System.assertEquals('Morkel', mainAcct.getSobjects('Contacts')[0].get('LastName'));
    }
}