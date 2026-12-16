trigger AccountTrigger23 on Account (after update) {
    if(Trigger.isAfter && Trigger.isUpdate){
        Set<Id> accIds = new Set<Id>();
        List<Contact> conList = new List<Contact>();
        for(Account acc : Trigger.new){
            if(acc.Phone != null && acc.Phone != Trigger.oldMap.get(acc.Id).Phone && Trigger.oldMap != null){
                accIds.add(acc.Id);
            }
        }
        for(Account acc : [Select id, Phone,(Select HomePhone from Contacts) from Account where id in: accIds]){
            if(acc.Contacts != null){
                for(Contact con : acc.Contacts){
                    con.HomePhone = acc.Phone;
                    conList.add(con);
                }
            }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
}