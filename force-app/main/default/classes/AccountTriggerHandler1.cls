public class AccountTriggerHandler1 extends TriggerHandler {
    List<Account> OldlstAccounts;
    Map<Id, Account> oldAccountMap;
    Set<Id> accIds = new Set<Id>();
    public AccountTriggerHandler1(){
        OldlstAccounts = (List<Account>)Trigger.old;
        System.debug('LIST OF ACCOUNTS ' + OldlstAccounts);
        oldAccountMap = (Map<Id, Account>)Trigger.oldMap;
        System.debug('MAP OF OLDER ACCOUNTS ' + oldAccountMap);
    }
	public static void saveFieldHistories(List<Account> newAccounts, Map<Id, Account> oldMap) {
		FieldTrackableService fts = FieldTrackableService.getInstance('Account');
		fts.saveFieldHistories(newAccounts, oldMap);
	}
    
    Public override void BeforeDelete(){
        System.debug('OldlstAccounts in before delete ' + OldlstAccounts);
        for(Account acc : OldlstAccounts){
            accIds.add(acc.Id);
        }
        for(Account acc : [Select id, (Select id from Cases) from Account where id in: accIds]){
            if(acc.Cases.size() > 0){
                Account accPreventDelete = (Account)Trigger.oldMap.get(acc.Id);
                accPreventDelete.AddError('You Cannot Delete an Account Which have associated Cases From AccountTrigger34..');
            }
        }
    }
    
    
}