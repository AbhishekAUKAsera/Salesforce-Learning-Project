trigger AccountTrigger24 on Account (after update) {
    if(Trigger.isAfter && Trigger.isUpdate){
        Map<Id, Account> accMap = new Map<Id, Account>();
        List<Contact> conList = new List<Contact>();
        for(Account acc : Trigger.New){
            if((acc.BillingCity != Trigger.oldMap.get(acc.Id).BillingCity ||
              acc.BillingStreet != Trigger.oldMap.get(acc.Id).BillingStreet ||
              acc.BillingState != Trigger.oldMap.get(acc.Id).BillingState ||
              acc.BillingCountry != Trigger.oldMap.get(acc.Id).BillingCountry ||
              acc.BillingPostalCode != Trigger.oldMap.get(acc.Id).BillingPostalCode)&& Trigger.oldMap != null){
                    accMap.Put(acc.Id, acc);
            }  
        }
        for(Contact con : [Select id, AccountId from Contact where AccountId in:accMap.keyset()]){
            if(accMap.ContainsKey(con.AccountId)){
                con.MailingCity = accMap.get(con.AccountId).BillingCity;
                con.MailingCountry = accMap.get(con.AccountId).BillingCountry;
                con.MailingPostalcode = accMap.get(con.AccountId).BillingPostalCode;
                con.MailingState = accMap.get(con.AccountId).BillingState; 
                con.MailingStreet = accMap.get(con.AccountId).BillingStreet;
                
                conList.add(con);
            }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
}