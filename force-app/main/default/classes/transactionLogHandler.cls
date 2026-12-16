public with Sharing class transactionLogHandler {
    
    Public static void doHandleException(System.Exception ex, String processName){
        Transaction_log__c transactionlog = new Transaction_log__c(error_Log__c = ex.getStackTraceString() + '<br/>' + ex.getMessage() +
         '<br/>' + ex.getCause() + '<br/>' + ex.getTypeName() + '<br/>' + ex.getLineNumber(),
           Exception_Time__c = System.now(), Process_Name__c = processName, class_Name__c=processName);
        
        if(Schema.SObjectType.Transaction_log__c.isCreateable()){
            insert transactionlog;
        } 
    }
}