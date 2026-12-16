trigger AccountTriggerEx9 on Account (after update) {
    
    List<Account> lstAccount = [Select id, fax, phone, (Select id, Fax, Phone from Contacts) from Account where Id in : Trigger.NewMap.Keyset()];
    List<contact> conListToUpdate = new List<contact>();
    
    if(!lstAccount.isEmpty()){
        for(Account acc : lstAccount){
            if(!acc.Contacts.isEmpty()){
                for(contact con : acc.Contacts){
                    con.Phone = acc.Phone;
                    con.Fax = acc.Fax;
                    conListToUpdate.add(con);
                }
            }
        }
    }
    if(!conListToUpdate.isEmpty()){
          update conListToUpdate;
    }  
}