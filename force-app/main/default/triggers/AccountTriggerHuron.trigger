trigger AccountTriggerHuron on Account (After Update) 
{
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        Set<Id> AccountIds = new Set<Id>();
        List<Contact> lstContacts = new List<Contact>();
        List<Contact> ContactstoUpdate = new List<Contact>();
        for(Account acc : Trigger.New)
        {
            System.debug('Trigger.New..: ' + Trigger.New);
            if(acc.BillingCity != Trigger.oldMap.get(acc.Id).BillingCity)
            {
                System.debug('acc.BillingCity..: ' + acc.BillingCity);
                System.debug('Trigger.oldMap.get(acc.Id).BillingCity..: ' + Trigger.oldMap.get(acc.Id).BillingCity);
                lstContacts = [Select id, AccountId, OtherPhone, HomePhone, MailingCity From Contact where AccountId =: acc.Id];
                System.debug('lstContacts..: ' + lstContacts);
                for(Contact con : lstContacts)
                {
                    con.MailingCity = Trigger.oldMap.get(acc.Id).BillingCity;
                    ContactstoUpdate.add(con);
                }
                System.debug('ContactstoUpdate..: ' + ContactstoUpdate);
                update ContactstoUpdate;
            }
        }
    }
}