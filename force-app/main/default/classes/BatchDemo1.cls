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
}