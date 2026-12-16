public class ContactBatchClass implements Database.Batchable<Sobject> {
    
    public Database.QueryLocator Start(Database.BatchableContext batchContext){
        //String Rating = 'Hot';
        System.debug('START METHOD');
        Return Database.getQueryLocator('SELECT Id, Name, AccountId FROM Contact WHERE AccountId!= null');
    }
    
    public void Execute(Database.BatchableContext batchContext, List<sobject> sobjectList){
        List<Contact> contactsList = (List<Contact>)sobjectList;
        System.debug('Execute Method');
    }
    
    public void Finish(Database.BatchableContext batchContext){
        System.debug('FINISH Method');
    }

}