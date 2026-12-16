//ROLL UP SUMMARY FUNCTIONALITY:
trigger ContactTriggeragain on Contact (after insert, after update, after undelete, after delete) 
{
    If(Trigger.isAfter)
    {
        List<Contact> contactList = new List<Contact>();
        Set<Id> AccountIdsSet = new Set<Id>();
        if(Trigger.isDelete)
        {
            contactList = Trigger.old;
        }
        else
        {
            contactList = Trigger.New;
            //Account A
            //Account B
            //If we are changing From Account A => Account B on Contact C so it dealing with Account B but not dealing with Account A.so count
            //on Account A should also get deducted.
        }
        for(Contact con : contactList)
        {
            if(con.AccountId != null)
            {
                AccountIdsSet.add(con.AccountId);
            }
            //Trigger.oldMap => Account as A on Contact C
            //Trigger.New => Account as B on Contact C
            
     ////If we are changing From Account A => Account B on Contact C so it dealing with Account B but not dealing with Account A.so count
            //on Account A should also get deducted.       
            if(Trigger.isUpdate)
            {
                contact oldContact = (Contact)Trigger.oldMap.get(con.Id);//Map<Id, Sobject> will be return so typecast it..
                if(oldContact.AccountId != con.AccountId)
                {
                    AccountIdsSet.add(oldContact.AccountId);
                }    
            }
        }
        /*Solution 1..: */
        /*
        List<Account> AccountList = [Select id, Name, Number_of_Contacts__c,(Select id, FirstName, LastName from Contacts) from Account where id in:AccountIdsSet];
        
        for(Account acc : AccountList)
        {
            List<Contact> RelatedContacts = acc.Contacts;
            if(RelatedContacts != null)
            {
                acc.Number_of_Contacts__c = RelatedContacts.size();
            }
            else
            {
                acc.Number_of_Contacts__c = 0;
            }
        }
        update AccountList; */
     //**********************************************************************************************   
        /*Solution 2..: using Aggregate Query */
        /*
        System.debug('###AccountIdsSet*** ' + AccountIdsSet);
        List<Account> AccountList = new List<Account>();
        List<AggregateResult> agrResult = [Select AccountId, Count(Id) from Contact where AccountId in: AccountIdsSet group by AccountId];
        Integer size = agrResult.size();
        for(Integer i = 0; i < size; i++)
        {
            AggregateResult agr = agrResult.get(i);
            Id accountId = (Id)agr.get('AccountId');
            Decimal count = (Decimal)agr.get('expr0'); //agr.get('alias');
            System.debug('$$$accountId&&&..: ' +accountId);
            System.debug('$$$count&&&..: ' +count);
            Account acc= new Account(Id = accountId, Number_of_Contacts__c = count);
            AccountList.add(acc);
            If(AccountIdsSet.contains(accountId)) //That means account have atleast 1 contact..
            {
                AccountIdsSet.remove(accountId); //we are removing those account having atleast one contact..
            }
        }
        for(Id accID : AccountIdsSet)//Here we are getting the Account Which doesnot have any contact 
        {
            Account acc = new Account(Id=accId, Number_of_Contacts__c = 0);
            AccountList.add(acc);
        }
        update AccountList;*/
        //************************************************************************************************************************
        /*  Solution 3  */
       Map<Id, Account> accountMap = new Map<Id, Account>();
        List<Contact> conList = [Select Id, Name, AccountId From Contact where AccountId in: AccountIdsSet];
        for(Contact c: conList){
            if(!accountMap.containsKey(c.AccountId)){
                accountMap.put(c.AccountId, new Account(Id= c.AccountId, Number_of_Contacts__c =1));
            }else{
                Account tempAccount = accountMap.get(c.AccountId);
                tempAccount.Number_of_Contacts__c += 1;
                accountMap.put(c.AccountId,  tempAccount);
            }
        }
        update accountMap.values(); //It will return List<Account>
    } 
    
    
}