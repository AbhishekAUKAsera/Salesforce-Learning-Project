public class FlowBuilderSeriesAccount {

    @InvocableMethod(label='Fetch Accounts' description='This is to Return the List of All Accounts' category='Account')
    public static List<List<Account>> welcomeMessage(List<List<String>> accountIdsList){
        List<List<Account>> allAccounts = new List<List<Account>>();
        //Here we use accountIdsList.get(0) because we need List<Account> of record not List<List<Account>>
        allAccounts.add([Select Id, Name From Account where Id IN : accountIdsList.get(0) Limit 10]);
        return allAccounts;
    }
}