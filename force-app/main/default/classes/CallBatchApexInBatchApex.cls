global class CallBatchApexInBatchApex implements Database.Batchable<Sobject>
{    
   Global Database.QueryLocator start(Database.BatchableContext bc)
   {
       string query = 'Select id, Name from Account';
       Return Database.getQueryLocator(query);
   }
   Global void Execute(Database.BatchableContext bc, List<Account> scope)
   {
       for(Account a : scope)
       {
           a.Name = a.Name + 'Updated by Batch job';
       }
       update scope;
   }
    global void Finish(Database.Batchablecontext bc)
    {
        
    }
}