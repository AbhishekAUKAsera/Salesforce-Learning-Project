public class BatchClass implements Database.Batchable<Account> {
    public Iterable<Account> start(Database.BatchableContext info){
        return new CustomIterable();
    }
    public void execute(Database.BatchableContext info, List<Account> scope){
        List<Account> accsToUpdate = new List<Account>();
        for(Account acc : scope){
            acc.Name = 'Changed';
            acc.NumberOfEmployees = 80;
            accsToUpdate.add(acc);
        }
        update accsToUpdate;
    }
    public void finish(Database.BatchableContext info){
   }
}