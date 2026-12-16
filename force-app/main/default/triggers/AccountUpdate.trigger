trigger AccountUpdate on Account (After Update, After Insert, Before Delete) 
{
    Set<Id> AccountIds = new Set<Id>();
    List<Contact> ContacttoInsert = new List<contact>();
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        for(Account acc : Trigger.New)
        {
            System.debug('Trigger.New..: ' + Trigger.New);
            if(acc.BillingCity != Trigger.oldMap.get(acc.Id).BillingCity) //if there is any change in the BillingCity field..
            {
                AccountIds.add(acc.Id);
                System.debug('AccountIDs .. : ' + AccountIds);
            }
        }
        List<Opportunity> lstOppty = [Select id, City__c, AccountId from Opportunity where AccountId IN: AccountIds];
        for(Opportunity opp : lstOppty)
        {
            opp.City__c = Trigger.NewMap.get(opp.AccountId).BillingCity;
            System.debug('New Opp City__c..: ' + Trigger.NewMap.get(opp.AccountId).BillingCity);
            System.debug('Old OPP City__c..: ' + Trigger.oldmap.get(opp.AccountId).BillingCity);
        }
        update lstOppty;
    }
    
    if(Trigger.isAfter && Trigger.isInsert)
    {
        for(Account acc : Trigger.New)
        {
            if(acc.AnnualRevenue > 50000)
            {
                Contact c = new Contact();
                c.FirstName = 'Smriti';
                c.LastName = 'Sharan';
                c.AccountId = acc.Id;
                
                ContacttoInsert.add(c);
            }
        }
        System.debug('**Cont List** ' + ContacttoInsert);
        insert ContacttoInsert;
    }
    
    if(Trigger.isBefore && Trigger.isDelete)
    {
        /*
        for(Account acc :Trigger.old){
            acc.AddError('You do not have permission to delete the Account.Please Contact System Administrator');
        }
     */
        AccountIds = Trigger.oldMap.keySet();
//These are the opp associated with acc which are closed won..
        List<opportunity> opportunityList = [Select id, AccountId, Name, StageName from Opportunity where AccountId in : AccountIds 
                                             AND isWon = True];
        Map<Id, Opportunity> opportunitiesMap = new Map<Id, Opportunity>();
        /*
        for(Account acc : Trigger.old)
        {
            for(opportunity opp : opportunityList)
            {
                if(acc.id == opp.AccountId)
                {
                    acc.AddError('You cannot delete the Account which has closed won Opportunity. Please Contact Your Administrator.');
                }
            }
        }
        */
        for(Opportunity opp : opportunityList)
        {
            if(!opportunitiesMap.containsKey(opp.AccountId))
            {
                opportunitiesMap.put(opp.AccountId, opp);
            }
        }
        for(Account acc : Trigger.old)
        {
            if(opportunitiesMap.containskey(acc.id))
            {
                 acc.AddError('You cannot delete the Account which has closed won Opportunity. Please Contact Your Administrator.');
            }
        }
    }   
}