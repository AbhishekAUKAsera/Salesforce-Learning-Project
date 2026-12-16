//If Account Industry is Updated put same in Contacts Description
trigger AccountConDesc on Account (After Update) {
    Map<String, Account> mapAc = new Map<String, Account>();
    List<Contact> lstCon = new List<Contact>();
    List<Contact> lstConUpdate = new List<Contact>();
    if(Trigger.isExecuting && Trigger.isAfter && Trigger.isUpdate){
        for(Account acc : Trigger.New){
            if(acc.Industry != Trigger.oldMap.get(acc.id).Industry){
                mapAc.put(acc.Id, acc);
            }
            if(mapAc.size() > 0){
                lstCon = [Select Id, Description, Account.Id from Contact where Account.Id =: mapAc.keySet()];
                if(lstCon.size() > 0){
                    for(Contact con : lstCon){
                        con.Description = mapAc.get(con.AccountId).Industry;
                        lstConUpdate.add(con);
                    }
                }
            }
        }
    }
    update lstConUpdate;
}