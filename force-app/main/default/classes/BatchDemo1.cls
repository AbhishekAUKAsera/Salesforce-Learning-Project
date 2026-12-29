global class BatchDemo1 implements Database.Batchable<Sobject> {
    
    private Integer magicNum = 0;
    
    global Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('Select id, Name From Account');
    }
    global void Execute(Database.BatchableContext bc, List<Account> Scope){
        System.debug('In execute Method');
        for(integer i = 0; i < 5; i++){
            magicNum = i;
        }
    }
    global void Finish(Database.BatchableContext bc){
        System.debug('IN FINISH METHOD');
        System.debug('MagicNum ' + magicNum); //In memory variable will PReserve its initial value i.e 0.  
    }
    /*
        This is the key point of the demo. Each batch phase (start, each execute, and finish) runs in a separate transaction, and since the class only implements 
        Database.Batchable<Sobject> — not Database.Stateful — instance variables are not preserved between transactions. So by the time finish() runs, magicNum is 
        re-initialized to its declared value:
        private Integer magicNum = 0;
        IN FINISH METHOD
        MagicNum 0
        Add Database.Stateful to the class declaration, which tells Salesforce to preserve instance variable values across all batch transactions:
    */
}