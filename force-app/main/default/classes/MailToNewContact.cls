Global class MailToNewContact implements Database.Batchable<sobject>
{
    Map<Id, Contact> IdContactMapBatch = new Map<Id, Contact>();
    global MailToNewContact(Map<Id, Contact> IdContactMap)
    {
        IdContactMapBatch = IdContactMap; //this is a map of records whose emailid is not null..
    }
    global Database.QueryLocator start(Database.BatchableContext bc)
    {
        return Database.getQueryLocator([Select id, FirstName, email from Contact where id in : IdContactMapBatch.keyset()]);
    }
    global void execute(Database.batchableContext bc, List<Contact> scope)
    {
        for(Contact con : scope)
        {
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            email.setToAddresses(new String[]{con.Email});
            email.setSubject('Subject of the Email');
            email.setPlainTextbody('Setting the PlainText body of your Mail');

            Messaging.sendEmail(new Messaging.SingleEmailMessage []{email});
        }
    }
    global void Finish(Database.BatchableContext bc)
    {

    }
    
}