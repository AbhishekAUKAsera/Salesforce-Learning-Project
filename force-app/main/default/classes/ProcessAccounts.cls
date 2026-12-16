global class ProcessAccounts implements Database.Batchable<Sobject>, Database.Stateful{
    
    Integer AccNumber=0;
    global Database.queryLocator start(Database.BatchableContext bc){
        return Database.getqueryLocator('SELECT Id, Name, AccountNumber From Account order by Name');
    }
    global void execute(Database.BatchableContext bc, List<Account> records){   
        for(Account acc : records){
            acc.AccountNumber = String.valueOf(AccNumber);
            AccNumber = AccNumber + 1;
            update records;
        }  
    }
    global void finish(Database.batchableContext bc){
        
    }

}