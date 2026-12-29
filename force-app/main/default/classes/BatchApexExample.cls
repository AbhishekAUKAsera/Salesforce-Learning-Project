global class BatchApexExample implements Database.Batchable<sObject> {
    global Database.QueryLocator start(Database.BatchableContext BC) {
        // collect the batches of records or objects to be passed to execute
         
        String query = 'SELECT Id, Name, createdDate, Is_Registration_Completed__c, Mark_For_Delete__c FROM Student__c';
        return Database.getQueryLocator(query);
    }
     
    global void execute(Database.BatchableContext BC, List<Student__c> studList) {
        
        List<Student__c> studentToUpdate = new List<Student__c>();
        for(Student__c st : studList) 
        {        
            if(st.Is_Registration_Completed__c == False && st.createdDate < system.today()-2)
            {
                st.Mark_For_Delete__c = 'Yes';
                studentToUpdate.add(st);
            }
        }
        try 
        {
            if(!studentToUpdate.isEmpty() && studentToUpdate.size()>0)
            {
                update studentToUpdate;
            }
        } 
        catch(Exception e) 
        {
            System.debug(e);
        }
         
    }   
     
    global void finish(Database.BatchableContext BC) {
        // execute any post-processing operations like sending email
    }
}