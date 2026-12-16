trigger AccountTrigger34 on Account (before Delete) {
    /*
    if(Trigger.isBefore && Trigger.isDelete){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : Trigger.old){
            accIds.add(acc.Id);
        }
        for(Account acc : [Select id, (Select id from Cases) from Account where id in: accIds]){
            if(acc.Cases.size() > 0){
                Account accPreventDelete = Trigger.oldMap.get(acc.Id);
                accPreventDelete.AddError('You Cannot Delete an Account Which have associated Cases');
            }
        }
    }*/
    new AccountTriggerHandler1().run();
}