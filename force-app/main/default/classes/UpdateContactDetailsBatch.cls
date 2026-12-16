Global class UpdateContactDetailsBatch implements Database.Batchable<Sobject> {
    Global Database.QueryLocator Start(Database.BatchableContext bContext){
        String ContactsQuery = 'SELECT Id, LastName, Phone, MobilePhone, title, Fax FROM Contact';
        return Database.GetQueryLocator(ContactsQuery);
    }
    Global void Execute(Database.BatchableContext bc, List<Sobject> recordsToProcess){
        List<Contact> contactsToUpdate = new List<contact>();
        if(!recordsToProcess.isEmpty()){
            for(Sobject obj : recordsToProcess){
                Contact con = (Contact)(obj);
                con.Title = 'Marketing Lead';
                con.Phone = '9988998899';
                con.MobilePhone = '9900990000';
                con.Fax = '9998881112';
                
                contactsToUpdate.add(con);
            }
        }
        if(!contactsToUpdate.isEmpty()){
            Database.Update(contactsToUpdate, false);
        }
    }
    global void Finish(Database.batchableContext bc){
        System.debug('Batch Job Id is..: ' + bc.getJobId());
        AsyncApexJob jobDetails = [SELECT Id, Status, totalJobItems, JobItemsProcessed, numberofErrors, CreatedBy.Email
                                  FROM AsyncApexJob WHERE Id =:bc.getJobId()];
    }

}