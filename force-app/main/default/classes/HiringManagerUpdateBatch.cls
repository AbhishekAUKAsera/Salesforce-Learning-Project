Global class HiringManagerUpdateBatch implements Database.Batchable<Sobject> {
    
    Global Database.QueryLocator Start(Database.BatchableContext bContext){
        String hrRecordsQuery = 'SELECT Id, name, location__c, contact_number__C, email_Id__c FROM Hiring_Manager__C';
        return Database.getQueryLocator(hrRecordsQuery);
    }
    Global void Execute(Database.BatchableContext bcontext, List<Sobject> recordsToProcess){
        if(!recordsToProcess.isEmpty()){
            
            List<Hiring_Manager__c> hrRecordsToUpdate = new List<Hiring_Manager__c>();
            List<Id> hrRecordsToDelete = new List<Id>();
            
            for(Sobject sobj : recordsToProcess){
                
                Hiring_Manager__c hrRecord = (Hiring_Manager__c)sobj;
                if(hrRecord.Email_Id__c != null){
                    hrRecord.Location__c = 'Hyderabad';
                    hrRecord.Contact_Number__c = '5555888899';
                    
                    hrRecordsToUpdate.add(hrRecord);   
                }else{
                    hrRecordsToDelete.add(hrRecord.Id);
                }
            }
            if(!hrRecordsToUpdate.isEmpty()){
                update hrRecordsToUpdate;
            }
            if(!hrRecordsToDelete.isEmpty()){
                Database.Delete(hrRecordsTodelete);
            }
        }
    }
    Global void Finish(Database.BatchableContext bContext){
        System.debug('Batch job Id is.. '+ bContext.getJobId());
        AsyncApexJob jobdetails = [SELECT Id, status, totaljobitems, jobitemsprocessed, numberoferrors, createdby.email from AsyncApexJob
                                   WHERE Id =: bContext.getJobId()];
        MessagingUtilityHelper.SendBatchJobStatusNotifications(jobdetails, 'HiringManagerUpdateBatch');
    }
}