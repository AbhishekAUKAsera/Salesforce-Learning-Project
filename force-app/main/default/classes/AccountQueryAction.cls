public class AccountQueryAction {
    @InvocableMethod(label='Get Account Names' description='Returns the list of account names corresponding to the specified account IDs.' category='Account')
    public static List<String> getAccountNames(List<Id> Ids){
        List<String> accountNames = new List<String>();
        List<Account> accounts = [SELECT Name FROM Account WHERE Id IN: Ids];
        Map<Id, String> idToName = new Map<Id, String>();
        for(Account acc : accounts){
            idToName.put(acc.Id, acc.Name);
        }
        for (String id : ids) {
            accountNames.add(idToName.get(id));
        }
        
        return accountNames;
    }
}