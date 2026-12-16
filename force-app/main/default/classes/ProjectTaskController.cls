public with sharing class ProjectTaskController {

    @AuraEnabled(cacheable=true)
    public static List<Project_Task__c> getTasks(){

        return [SELECT Id, Name, Stage__c, Due_Date__c, Owner.Name FROM Project_Task__c
        ORDER BY Due_Date__c ASC];
    }

    @AuraEnabled
    public static void UpdateTaskStage(Id TaskId, String newStage){

        Project_Task__c task = [SELECT Id, Stage__c FROM Project_Task__c WHERE Id =: TaskId LIMIT 1];
        task.Stage__c = newStage;
        update task;
    }

}