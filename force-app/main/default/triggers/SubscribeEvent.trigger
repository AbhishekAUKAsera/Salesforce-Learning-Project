//Platform Event in Salesforce: Publish Platform event with Apex -> UpdateAccountClass|Subscribe with Trigger|Automated User
//In order to debug the platform Event use Automated User debug logs.
/*
UseCase: When an Account is Updated With Customer Priority Field as High, Update the Priority field related Case records 
         with Same Value. However, the last modified by of those Updated case record should not be the one who modified 
         the account record.
*/

trigger SubscribeEvent on Update_Case_on_Account_Update__e (after insert) {
    List<Id> accIds = new List<Id>();
    List<Case> caseUpdatedList = new List<Case>();
    
    for(Update_Case_on_Account_Update__e eventObj : Trigger.New){
        accIds.add(eventObj.AccountId__c);
    }
    List<Account> AccWithCases = [SELECT Id, CustomerPriority__c,(SELECT Id, Priority FROM Cases) FROM Account WHERE Id IN:accIds]; 
    
    for(Account accObj : AccWithCases){
        for(Case caseobj : accObj.cases){
           caseobj.Priority = accObj.CustomerPriority__c;
           caseUpdatedList.add(caseobj);
        }
    }  
    update caseUpdatedList;                                                           
}