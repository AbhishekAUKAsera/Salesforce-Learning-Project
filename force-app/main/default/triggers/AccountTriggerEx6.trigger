trigger AccountTriggerEx6 on Account (before delete) {
    if(Trigger.isbefore && Trigger.isDelete){
        for(Account acc : Trigger.old){
            if(acc.Active__c == 'Yes'){
                acc.AddError('you cannot Delete an Active Account Record');
            }
        }
    }
}