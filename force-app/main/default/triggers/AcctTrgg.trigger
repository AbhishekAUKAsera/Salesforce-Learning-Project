//Whenever Phone field is updated in Account then name field should also get updated with name = name + phone number in Accounts..
trigger AcctTrgg on Account (before delete, after update, before update) 
{
   //Whenever we are using Relationship query we have to go with the Set to store the unique parent Id.
    Set<Id> acctIdSet = new Set<Id>();
    Map<Id, Account> mAcc = new Map<Id, Account>();
    
    if(Trigger.isBefore && Trigger.isDelete)
    {
        //in the first for loop we have all the accounts and keep it in set.
        for(Account acc : Trigger.old)
        {
            acctIdSet.add(acc.Id);
        }
  //here we are filtering Account with Contacts from the AccountId we get from first for Loop..      
        for(Account a : [Select id, name,(Select id, FirstName, LastName, AccountId from Contacts) from Account where id in : acctIdSet])
        {
 //Whenever we are using Relationship query we have to go with the Map.
            mAcc.put(a.Id, a);
        }
        System.debug('Size of Map..: ' + mAcc.size());
        System.debug('KeySet Val..: ' + mAcc.keySet());
        
        for(Account al : trigger.old)
        {
            if(mAcc.get(al.Id).Contacts.size() >= 2)
            {
                al.AddError('Account Delete Not Possible if Acct has > 2 Contacts');
            }
        }  
    }
    
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        Set<Id> AccountIds = new Set<Id>();
        List<Contact> lstContacts = new List<Contact>();
        List<Contact> ContactstoUpdate = new List<Contact>();
        for(Account acc : Trigger.New)
        {
            System.debug('Trigger.New..: ' + Trigger.New);
            if(acc.Phone != Trigger.oldMap.get(acc.Id).Phone)
            {
                System.debug('acc.Phone..: ' + acc.Phone);
                System.debug('Trigger.oldMap.get(acc.Id).Phone..: ' + Trigger.oldMap.get(acc.Id).Phone);
                lstContacts = [Select id, AccountId, OtherPhone, HomePhone From Contact where AccountId =: acc.Id];
                System.debug('lstContacts..: ' + lstContacts);
                for(Contact con : lstContacts)
                {
                    con.OtherPhone = Trigger.oldMap.get(acc.Id).Phone;
                    con.HomePhone = acc.Phone;
                    ContactstoUpdate.add(con);
                }
                System.debug('ContactstoUpdate..: ' + ContactstoUpdate);
                update ContactstoUpdate;
            }
        }
    }
    
    if(trigger.isBefore && Trigger.isUpdate)
    {
        for(Account acc : Trigger.new)
        {
             if(acc.Phone != Trigger.oldMap.get(acc.Id).Phone)
             {
                 acc.Name = acc.Name + acc.Phone;
             }
        }
    }
    
}