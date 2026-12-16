trigger SyncHrRecordsTrigger on Hiring_Manager__c (after insert, after Update) {
    
    if(Trigger.isAfter && Trigger.isInsert){
        for(Hiring_Manager__c hrRecord : Trigger.New){
            
            //Get The HR Record Details and prepare the JSON Format for HRRecord.
            System.JSONGenerator hrGenerator = System.JSON.createGenerator(true);
            
            hrGenerator.writeStartObject();
                hrGenerator.writeStringField('hrName', hrRecord.Name);
                hrGenerator.writeStringField('hrPhone', hrRecord.Contact_Number__c);
                hrGenerator.writeStringField('hrCity', hrRecord.Location__c);
                hrGenerator.writeStringField('hrEmail', hrRecord.Email_Id__c);
            hrGenerator.writeEndObject();
          
            //Pass the JSON Content to Future Method, To Sync the Record with Provider.
            SynchronizeHRRecordsHelper.SyncHRRecords(hrGenerator.getAsString());
        }
        HiringManagerHandler.AfterInsert(Trigger.New);
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        HiringManagerHandler.AfterUpdate(Trigger.NewMap);
    }

}