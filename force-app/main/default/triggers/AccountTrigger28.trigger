trigger AccountTrigger28 on Account (before update, Before Delete, after Update) {
    if(Trigger.isBefore && Trigger.isUpdate){
        for(Account acc : Trigger.new){
            if(acc.CreatedDate < system.today()-6){
                acc.AddError('You cannot update Account Created 7 days back coming from AccountTrigger28');
            }
        }
    }
    if(Trigger.isBefore && Trigger.isDelete){
        List<Contact> lstContacts = [SELECT Id, FirstName, LastName, AccountId FROM Contact WHERE AccountId IN :
                                    Trigger.oldMap.KeySet()];
        for(Contact con : lstContacts){
            con.AccountId = null;
        }
        Update lstContacts;
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        List<Contact> contactsToUpdate = new List<Contact>();
        List<Account> lstAccount = [SELECT Id, Name, Phone, Fax,
                                   (SELECT Id, FirstName, LastName, Phone, Fax FROM Contacts)
                                   FROM Account];
        if(!lstAccount.isEmpty()){
            for(Account acc : lstAccount){
                if(!acc.Contacts.isEmpty()){
                    for(Contact con : acc.Contacts){
                        con.Phone = acc.Phone;
                        con.Fax = acc.Fax;
                        
                        contactsToUpdate.add(con);
                    }
                }
            } 
        }
    }
    
}