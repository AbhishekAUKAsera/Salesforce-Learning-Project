public class AccountCalculator {
	@future
    public static void countContacts(List<Id> accIds){
        List<Account> accList = [SELECT Id, (SELECT Id FROM Contacts) FROM Account
                                WHERE Id IN: accIds];
        for(Account acc : accList){
            acc.Number_of_contacts__c = acc.Contacts.size();
        }
        if(!accList.isEmpty()){
            update accList;
        }
    }
}

/*	List<Account> lstAccount = [SELECT Id, Name FROM Account];
    List<Id> accIds = new List<Id>();
    for(Account acc : lstAccount){
        accIds.add(acc.Id);
    }
    AccountCalculator.countContacts(accIds);
 * 
 */