public class QueueableDemo implements System.Queueable {
    
    public void execute(System.QueueableContext context){
        System.debug('Inside the Execute method of Queueable Job');
        List<Account> lstAccounts = [Select id, name from Account Limit 50];
        System.debug('listofAccounts: ' + lstAccounts);
    }

}