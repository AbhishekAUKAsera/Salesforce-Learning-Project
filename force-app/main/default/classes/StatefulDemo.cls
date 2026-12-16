global class StatefulDemo implements Database.Batchable<Sobject>, Database.Stateful {
    private integer magicNum = 0;
    
    global Database.QueryLocator start(Database.BatchableContext bc){
        System.debug('In the Start MEthod with Database.StateFul');
        return Database.getQueryLocator('Select id, Name From Account Limit 100'); //89
    }
    global void Execute(Database.BatchableContext bc, List<Sobject>scope){
        System.debug('In the Execute Method with Database.StateFul');
        for(Integer i = 0; i <= 5; i++){
            magicNum++;
        }
    }
    global void Finish(Database.BatchableContext bc){
        System.debug('In the finish Method with Database.StateFul ');
        System.debug('MAGICNUM ' + magicnum);
    }

}