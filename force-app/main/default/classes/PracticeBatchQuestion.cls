Global class PracticeBatchQuestion implements database.Batchable <Sobject>,Database.Stateful
{
    global integer count=1;
    Account acc;
    global database.QueryLocator start(database.BatchableContext bcontext)
    {
        String ContactQuery='select id,firstName,lastName from contact';
        return database.getQueryLocator(ContactQuery);
        
    }
    global void execute (database.BatchableContext bcontext, List<Sobject> RecordToprocesssed)
    {
        IF(!RecordToprocesssed.isEmpty())
        {
            list<contact> contactlist = (list<contact>) RecordToprocesssed;
            
            for(contact con:contactlist)
            {
                con.FirstName ='Abhishek - '+count;
                count = count+1;   
            }
            Update contactlist;   
          //  FutureMethodRecordProcessing.ProcessRecords(); //First error: Future method cannot be called from a future or batch method: FutureMethodRecordProcessing.ProcessRecords()	
        } 
    }
    global void finish(database.BatchableContext bcontext)
    {
        batchUpdateAccountsContacts upcon = new batchUpdateAccountsContacts();
       id jobid = Database.executeBatch(upcon, 10);
        id accountjobid = System.enqueueJob(new ContactsQueueable(acc));
        system.debug('Job Id is :'+bcontext.getJobId());
        AsyncApexJob Jobdetails = [select id, status,totaljobitems, jobitemsprocessed, NumberofErrors, Createdby.email from AsyncApexJob
                                   where id =: bcontext.getJobId()];
        // FutureMethodRecordProcessing.ProcessRecords(); //First error: Too many future calls: 1
    }
}