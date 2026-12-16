trigger AccountTrigger25 on Account (after update) {
    if(Trigger.isUpdate && Trigger.isAfter){
        Set<Id> accIds = new Set<Id>();
        List<contact> conList = new List<contact>();
        For(Account acc : Trigger.new){
            if((acc.BillingCity != Trigger.oldMap.get(acc.Id).BillingCity ||
              acc.BillingStreet != Trigger.oldMap.get(acc.Id).BillingStreet ||
              acc.BillingState != Trigger.oldMap.get(acc.Id).BillingState ||
              acc.BillingCountry != Trigger.oldMap.get(acc.Id).BillingCountry ||
              acc.BillingPostalCode != Trigger.oldMap.get(acc.Id).BillingPostalCode)&& Trigger.oldMap != null){
                    accIds.add(acc.Id);
                }
        }
        for(Account acc : [Select id, BillingCity, BillingStreet, BillingState, BillingCountry, BillingPostalCode,(Select id from contacts) from Account where id in : accIds]){
            if(acc.Contacts != null){
                for(Contact con : acc.Contacts){
                    con.MailingCity = acc.BillingCity;
                    con.MailingCountry = acc.BillingCountry;
                    con.MailingStreet = acc.Billingstreet;
                    con.MailingState = acc.BillingState;
                    con.MailingPostalCode = acc.BillingPostalCode;
                    
                    conList.add(con);
                }
            }
        }
        if(!conList.isempty()){
            update conList;   
        }
    }

}