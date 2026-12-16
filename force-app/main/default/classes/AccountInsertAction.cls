public class AccountInsertAction {
    @InvocableMethod(label='Insert Accounts' description='Inserts the accounts specified and returns the IDs of the new accounts or null if account is failed to create.' category = 'Account')
    public static List<Id> InsertAccounts(List<Account> Accounts){
        Database.SaveResult [] results = Database.insert(accounts, false);
        List<Id> accountIds = new List<Id>();
        for(Database.saveResult result : results){
            if(result.isSuccess()){
                accountIds.add(result.getId());
            }else{
                accountIds.add(null);
            }
        }
        return accountIds;
    }
}