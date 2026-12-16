Global class HiringManagerQueueable implements System.Queueable{

    Global void Execute(System.QueueableContext qContext){
        Hiring_Manager__c hrRecord = new Hiring_Manager__c();
            hrRecord.Name = 'Johny Lever';
            hrRecord.Location__c = 'Chennai';
        	hrRecord.Contact_Number__c = '8537730124';
        	hrRecord.Email_Id__c = 'johnjohnny@getnada.com';
        
        insert hrRecord;
        if(hrRecord.Id != null){
            System.debug('Hr Record Id is ' + hrRecord.Id);
            Id PosJobId = System.enqueueJob(new PositionsQueueable(hrRecord));
        }  
    }
}