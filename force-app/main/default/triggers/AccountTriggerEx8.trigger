trigger AccountTriggerEx8 on Account (before delete) {
    if(Trigger.isbefore && Trigger.isDelete){
        List<Contact> conList = [Select id, AccountID from contact where AccountId in : Trigger.oldMap.keySet()];
        if(!conList.isempty()){
            for(contact con : conlist){
                con.AccountId = null;
            }
        }
        update conList;
    }

}