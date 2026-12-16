//Rollup Summary logic through Trigger..
/*
 * step1: Get accountId's from new Contact and old Contact and store in the set
 * step2: query all the accounts from above with set of contacts.
 * step3: Update the number of contacts in custom field..
 * 
 * This has been called in trigger rolluponcontact.apext..
 */
public class Countcontact {
    Public Static void countContacts(List<contact> newContact, List<contact> oldContact){
        Set<id> accids = new Set<id>();
        try{
            if(newContact != null)
            {
                for(Contact c : newContact)
                {
                    if(c.AccountId != null)
                    {
                        accids.add(c.AccountId);
                    }
                }
            }
            if(oldContact != null)
            {
                for(Contact c : oldContact)
                {
                    accids.add(c.AccountId);
                }
            }
            List<Account> accList = [Select id, Number_of_Contacts__c,(Select id from Contacts) from Account where id in: accids];
            if(accList != null)
            {
                for(Account accvalue : accList)
                {
                    accvalue.Number_of_Contacts__c = accvalue.Contacts.size();
                }
            }
            if(!accList.isEmpty())
            {
                update accList;
            }
        }
        catch(Exception ex)
        {
            System.debug('Exception Message..: ' + ex.getMessage());
        }
    }
    
}