public class AccountBatchClass implements Database.Batchable<Sobject> {
    
    private String rating;
    public AccountBatchClass(String rating){
        this.rating = rating;
    }
   /* public AccountBatchClass(String rating, List<Account> accountList, ContactTriggerHelper conthelper){
        this.rating = rating;
    }
    public AccountBatchClass(List<Account> accountList){
        this.rating = rating;
    }
    public AccountBatchClass(ContactTriggerHelper conthelper){
        this.rating = rating;
    }*/
    public Database.QueryLocator Start(Database.BatchableContext batchContext){
        //String Rating = 'Hot';
        System.debug('START METHOD');
        RETURN Database.getQueryLocator('SELECT Id, Name, Rating FROM Account WHERE Rating =: rating LIMIT 1000000');
        //System.AsyncException: Database.executeBatch cannot be called from a batch start, batch execute, or future method.
        //Salesforce explicitly blocks you from calling Database.executeBatch inside Start or Execute methods to prevent runaway endless loops.
       /* ContactBatchClass conbatch = new ContactBatchClass();
        Id jobid = Database.ExecuteBatch(conbatch);*/
    }
    
    public void Execute(Database.BatchableContext batchContext, List<sobject> sobjectList){
        List<Account> accountsList = (List<Account>)sobjectList;
        System.debug('Execute Method ' + accountsList);
        for(Account acc : accountsList){
            System.debug('Acc ' + acc.Name + ' ' + acc.Rating);
        }
  //System.AsyncException: Database.executeBatch cannot be called from a batch start, batch execute, or future method.
       /* ContactBatchClass conbatch = new ContactBatchClass();
        Id jobid = Database.ExecuteBatch(conbatch);*/
    }
    
    public void Finish(Database.BatchableContext batchContext){
        System.debug('FINISH Method');
        //CHAINING OF BATCH JOB CALLING 2 FROM First..
        ContactBatchClass conbatch = new ContactBatchClass();
        Id jobid = Database.ExecuteBatch(conbatch);
    }

}