trigger MyAccountTrigger on Account (After Insert, After Update, Before Update, Before Delete) {
    List<Contact> cclist = new List<Contact>();
    if(Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate))
    {
        List<Account> Accountstoupdate = new List<Account>();
        for(Account acc : Trigger.New)
        {
            Account acct = new Account();
            if(acc.Rating=='Hot' && acc.Priority__c != 'p1')
            {
                acct.id = acc.Id;
                acct.priority__c = 'p1';
                Accountstoupdate.add(acct);                
            }
        }
        update Accountstoupdate; //we cannot perform dml operation in after update with the same instance..     
    }    
    if(Trigger.isAfter && Trigger.isInsert)
    {
        List<Contact> cntList = new List<contact>();
        for(Account acc : Trigger.New)
        {
            System.debug('Trigger.New..: ' + Trigger.New);
            Contact c = new Contact();
            c.AccountId = acc.Id;
            c.LastName = acc.Name;
            c.Phone = acc.Phone;
            cntList.add(c);
            insert cntList;
        }
    }    
    if(Trigger.isBefore && Trigger.isUpdate)
    {
        for(Account acc : Trigger.New)
        {
            if(acc.Phone != Trigger.oldMap.get(acc.Id).Phone)
            {
                System.debug('Trigger.oldMap Contains..: ' + Trigger.oldMap);
                acc.Name = acc.Name + acc.Phone;
            }
        }
    }
    
    If(Trigger.isBefore && Trigger.isDelete)
    {
        for(Account acc : Trigger.old)
        {
            //acc.addError('You are not Authorized to Delete an Account due to MyAccountTrigger..');
            //-----------------------------------------------------------------------------------------
            integer ContactCounts = [Select count() from Contact where AccountId in: Trigger.oldMap.KeySet()];            
            if(ContactCounts >= 2)
            {
                acc.addError('You are not Authorized to Delete an Account due to 2 or more CONTACTS Associated and due to MyAccountTrigger..');
            }
            
        }
    }

}