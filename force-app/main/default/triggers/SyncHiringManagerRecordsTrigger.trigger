trigger SyncHiringManagerRecordsTrigger on Hiring_Manager__c (After Insert, After Update) {
    if(Trigger.isAfter && Trigger.isInsert){
        SyncHiringManagerRecordsHandler.AfterInsert(Trigger.New);
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        Map<Id, Hiring_Manager__c> hrRecordsUpdated = new Map<Id, Hiring_Manager__c>();
        for(Hiring_Manager__c hr : Trigger.New){
            //Check Whether the HR Records got modified or not
            if( (Trigger.oldMap.get(hr.Id).Name != hr.Name) || (Trigger.oldMap.get(hr.Id).Location__c != hr.Location__c) || 
               (Trigger.oldMap.get(hr.Id).Contact_Number__c != hr.Contact_Number__c) || (Trigger.oldMap.get(hr.Id).Email_Id__c != hr.Email_Id__c) ){
                hrRecordsUpdated.put(hr.Id, hr);
            }
        }
        if(! hrRecordsUpdated.isEmpty()){
            SyncHiringManagerRecordsHandler.AfterUpdate(hrRecordsUpdated);
        }
//But there is one issue with the below case if user didnot modify anything just click on Edit and at the same time just click on save then above is
//the solution
        //SyncHiringManagerRecordsHandler.AfterUpdate(Trigger.NewMap);
    }
}