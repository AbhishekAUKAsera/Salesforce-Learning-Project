trigger AccountTriggerEx11 on Account (before insert) {
    if(Trigger.isBefore && Trigger.isInsert){
        for(Account acc : Trigger.New){
            if(acc.Industry != null && acc.Industry=='Insuarnce'){
                acc.Rating='Hot';
            }
        }
    }
}