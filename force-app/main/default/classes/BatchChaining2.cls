global class BatchChaining2 implements Database.Batchable<sobject>
{
   global database.QueryLocator start(Database.BatchableContext bc)
   {
       String query = 'Select id, Name, Phone from Account';
       return Database.getQueryLocator(query);
   }
   global void execute(Database.BatchableContext bc, List<Account>scope)
   {
       for(Account a : scope)
       {
           a.Phone = a.Phone + '1';
       }
       update scope;
   }
   global void Finish(Database.BatchableContext Bc)
   {
       CallBatchApexInBatchApex bc1 = new CallBatchApexInBatchApex();
       Database.executeBatch(bc1);
   }
}