trigger oppupdate on Opportunity (after Update) {
    Set<Id> AccountId = new Set<Id>();
    List<Account> lstAccounts = new List<Account>();
    List<Contact> lstContacts = new List<Contact>();
    if(Trigger.isAfter && Trigger.isUpdate){
        for(Opportunity opp : Trigger.New){
            if(opp.TestPhoneOpportunity__c != Trigger.oldMap.get(opp.Id).TestPhoneOpportunity__c){
                AccountId.add(opp.AccountId);
            }
            List<Account> lstAccount = [Select id, Name, (Select id, FirstName, LAstName from Contacts) from Account where id in: AccountId];
            for(Account acc : lstAccount){
                List<contact> lstcontact = acc.Contacts;
                acc.TestPhoneAccount__c = opp.TestPhoneOpportunity__c;
                lstAccounts.add(acc);
                for(Contact con : lstContact){
                    con.TestPhoneContact__c = opp.TestPhoneOpportunity__c;
                    lstContacts.add(con);
                }
            }
        }
        update lstAccounts;
        update lstContacts;
    }

}