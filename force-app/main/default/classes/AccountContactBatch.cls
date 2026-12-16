Global class AccountContactBatch implements Database.Batchable<SObject> 
{
    Global Database.QueryLocator Start(Database.BatchableContext bcontext)
    {
        String AccountRecordsQuery  = 'SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalcode, BillingCountry,' + 
            '(SELECT Id, AccountId, MailingStreet, MailingCity, MailingState, MailingPostalCode, MailingCountry FROM Contacts) ' +             
            'FROM Account';
        
        return Database.getQueryLocator(AccountRecordsQuery);//it will divide these records into various small batches..
        // return Database.getQueryLocator(ContactRecordQuery);
    }
    //Here List<SObject> recordsToProcess is a Batch..   
    Global void Execute(Database.BatchableContext bcontext, List<SObject> recordsToProcess)
    {
        if(! recordsToProcess.isEmpty()) //if records are there in the batch then..
        {
            //because we have to update the multiple Contact records not one so for that we need a list collection..
            List<Contact> contacttoupdate = new List<Contact>();
            
            //iterating each and every record from the batch..
            for(SObject obj : recordsToProcess) //collecting each and every record from the batch..
            {
                //because SObject is a generic type on that we can't perform any operation so for that we need to explicitly convert them..
                Account accRecord = (Account) obj; //Explicitly converting into my own type..
                /*
Contact con = new Contact();  //Explicitly converting into my own type..

con.AccountId = accRecord.Id  ;
con.MailingStreet = accRecord.BillingStreet;
con.MailingCity = accRecord.BillingCity;
con.MailingState = accRecord.BillingState;
con.MailingPostalCode = accRecord.BillingPostalCode;
con.MailingCountry = accRecord.BillingCountry;*/
                List<Contact> lstContacts = accRecord.Contacts;
                for(Contact con : lstContacts){
                    con.AccountId = accRecord.Id  ;
                    con.MailingStreet = accRecord.BillingStreet;
                    con.MailingCity = accRecord.BillingCity;
                    con.MailingState = accRecord.BillingState;
                    con.MailingPostalCode = accRecord.BillingPostalCode;
                    con.MailingCountry = accRecord.BillingCountry;
                    
                    //because we can't perform update operation on each and every record seperately..
                    //Adding it to the collection..
                    contacttoupdate.Add(con);
                }
            }
            
            if(!contacttoupdate.isEmpty())
            {
                Update contacttoupdate; //that means we are using bulkification process here..
            }
        }
        
    }
    
    //AsyncApexJob is a standard object which will hold all the batch job standard information..
    //Batch job ID will be available inside the Database.BatchableContext class..
    
    Global Void Finish(Database.BatchableContext bcontext)
    {
        System.debug('Batch Job Id is...: ' + bcontext.getJobId());
        
        //track the status of job object..
        //createdby.email-> the person who has created the batchjob i.e the owners emailid.. 
        //totaljobitems = 'How many Batches are available'.. 
        //jobitemsprocessed = How many batches processed by salesforce. 
        //numberoferrors = How many batches failed..
        
        AsyncApexJob jobDetails = [Select id, status, totaljobitems, jobitemsprocessed,
                                   numberoferrors, createdby.email
                                   from AsyncApexJob
                                   where id =: bcontext.getJobId()];
        //in "AsyncApexJob" class 'system.debug' statement doesn't work.. so in that case we need to prepare an email template..
        MessagingUtilityHelper.sendbatchjobstatusnotifications(jobDetails, 'AccountContactBatch');
    }
    
}