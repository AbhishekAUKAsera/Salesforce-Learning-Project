global class ContactBatch implements Database.Batchable<Sobject>, Database.StateFul
{
    Global Integer total_size = 0;
    global Integer Fail_size = 0;
    global Integer Success_size = 0;
    Global Database.QueryLocator start(Database.BatchableContext bc)
    {
        String Query = 'Select id, Name, Fax, Email, MobilePhone, Description, Account.Name, Account.Rating, Account.Phone, Account.Fax, Account.Industry from Contact where AccountId != null';
        AsyncApexJob[] apexJobs = [Select Id, ApexClassId, JobType, Apexclass.Name, NumberofErrors, JobItemsProcessed, TotalJobItems, Status 
                                   from AsyncApexJob where Id =: bc.getJobId()];
        System.debug('Batch status in start Method.. ' + apexJobs);
        Return Database.getQueryLocator(Query);
    }
    Global void Execute(Database.BatchableContext bc, List<Contact> ContactList)
    {
        AsyncApexJob[] apexJobs = [Select Id, ApexClassId, JobType, Apexclass.Name, NumberofErrors, JobItemsProcessed, TotalJobItems, Status 
                                   from AsyncApexJob where Id =: bc.getJobId()];
        System.debug('Batch status in Execute Method of Parent.. ' + apexJobs);
        
         AsyncApexJob[] apexJobsChild = [Select Id, ApexClassId, JobType, Apexclass.Name, NumberofErrors, JobItemsProcessed, TotalJobItems, Status 
                                   from AsyncApexJob where Id =: bc.getChildJobId()];
        System.debug('Batch status in Execute Method of child.. ' + apexJobsChild);
        
        Integer size = ContactList.size();
        total_size = total_size + size;
        /*
* total_size = 0
* batch_chunk = 2
* 0 + 2 = 2
* batch_chunk = 3
* 2+2=4
* 
*/
        for(integer i= 0; i < size; i++)
        {
            Contact con = ContactList.get(i);
            if(con.Fax == null || con.Fax == '')
            {
                con.Fax = con.Account.Fax;
            }
            if(con.MobilePhone == null || con.MobilePhone == '')
            {
                con.MobilePhone = con.Account.Phone;
            }
            con.Email = 'abhishek.kasera' + i + '@ksolves.com';
            con.Description = con.Account.Name + ' ' + con.Account.Industry +' ' + con.Account.Rating +' ' + con.Email;
        }
        //update ContactList;
        Database.SaveResult[] Result = Database.update(ContactList);
        Integer size_result = Result.Size();
        for(Integer i = 0; i<size_result; i++)
        {
            Database.SaveResult sr = Result.get(i);
            if(sr.isSuccess())
            {
                Success_size += 1;
            }
            else
            {
                Fail_size += 1;
            }   
        }  
    }
    Global void Finish(Database.BatchableContext bc)
    {
        AsyncApexJob[] apexJobs = [Select Id, ApexClassId, JobType, Apexclass.Name, NumberofErrors, JobItemsProcessed, TotalJobItems, Status 
                                   from AsyncApexJob where Id =: bc.getJobId()];
        System.debug('Batch status in Finish Method.. ' + apexJobs);
        
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setSubject('Status of Batch Class: ContactBatch');
        email.setSenderDisplayName('Abhi Kasera Son of Sunil Kasera');
        email.setHtmlBody('Dear User, <br/> Batch Processed ' + 
                          '<br/> total Records : ' + total_size + 
                          '<br/> Success count : ' + Success_size + 
                          '<br/> Failed Count : ' + Fail_size);
        
        List<String> emailTo = new List<String>();
        emailTo.add('abhishek6966@gmail.com');
        emailTo.add('abhishek.kasera@ksolves.com'); 
        
        email.setToAddresses(emailTo);
        
        Messaging.SingleEmailMessage[] emailList = new List<Messaging.SingleEmailMessage>();
        emailList.add(email);
        Messaging.sendEmail(emailList, false); //False - Partial PRocessing the success one will get mail and failure one will not
        //True - In case any of the mail is failed no user will get the mail.
        
    }
    
}