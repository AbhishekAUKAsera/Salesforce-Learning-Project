trigger AccountTriggerEx1 on Account (before insert, before update) {
    if((Trigger.isBefore) && (Trigger.isInsert || Trigger.isUpdate)){
        for(Account acc : Trigger.New){
            if(acc.Industry == 'Banking' || acc.Industry == 'HealthCare'){
                acc.Rating = 'Hot';
            }
        }
    }
}