Global class UpdateContact implements Database.Batchable<Sobject>, Database.Stateful
{
    List<contact> ContacttoInsert = new List<Contact>();
    List<contact> ContacttoUpdate = new List<Contact>();
    Global Database.QueryLocator start(Database.BatchableContext  bContext)
    {
        String SelectContacts = 'Select id, FirstName, LastName from Contact';
        return Database.getQueryLocator(SelectContacts);
    }
    Global Void Execute(Database.BatchableContext bContext, List<Sobject>Records)
    {
        if(!Records.isEmpty())
        {
            for(Sobject obj : Records)
            {
                For(integer count = 1; count < Records.size(); count++)
                {
                    Contact con = (Contact)obj;
                    if(con.FirstName == 'Abhishek')
                    {
                        con.FirstName = 'Abhishek' + count;
                        ContacttoUpdate.add(con);  
                    }
                    else
                    {
                        Contact cont = new Contact();
                        cont.FirstName = 'Abhishek' + count;
                        ContacttoInsert.add(cont);                        
                    }                   
                }
            }
        }
        if(!ContacttoUpdate.isEmpty())
        {
            Database.SaveResult[] results = Database.update(ContacttoUpdate, false);
        }
        if(!ContacttoInsert.isEmpty())
        {
            Database.SaveResult[] resultinserted = Database.insert(ContacttoInsert, false);
        }
    }
    Global void Finish(Database.BatchableContext bContext)
    {
        System.debug('Batch job id is..: ' + bContext.getJobId());
        AsyncApexJob jobDetails = [Select id, Status, TotalJobItems, jobItemsProcessed, NumberofErrors, CreatedBy.Email from AsyncApexJob
                                   where id=: bContext.getJobId()];
    }
}