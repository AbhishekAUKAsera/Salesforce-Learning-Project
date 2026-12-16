trigger AccountTrigger33 on Account (before Delete) {
    if(Trigger.isBefore && Trigger.isDelete){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : Trigger.old){
            accIds.add(acc.Id);
        }
        for(Account acc : [Select id, (Select id from Opportunities) from Account where id in: accIds]){
            if(acc.Opportunities.size() > 0){
                Account accDontDelete = Trigger.oldMap.get(acc.Id);
                accDontDelete.AddError('You Cannot Delete an Account Which have associated Opportunities');
            }
        }
    }
}