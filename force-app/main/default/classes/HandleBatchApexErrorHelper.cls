public with sharing class HandleBatchApexErrorHelper {
  public static void afterInsert(List<BatchApexErrorEvent> errorEventList) {
    Set<Id> asyncApexJobIdSet = new Set<Id>();
    //collecting the id of batch jobs which are making this platform event fired.
    for (BatchApexErrorEvent batchApexError : errorEventList) {
      asyncApexJobIdSet.add(batchApexError.AsyncApexJobId); //The AsyncApexJob record for the batch Apex job that fired this event.
    }
    Map<Id, AsyncApexJob> jobs = new Map<Id, AsyncApexJob>(
      [
        SELECT Id, ApexClass.Name
        FROM AsyncApexJob
        WHERE Id IN :asyncApexJobIdSet
      ]
    );
    List<Task> taskList = new List<Task>();
    for (BatchApexErrorEvent evt : errorEventList) {
      AsyncApexJob jobDetails = jobs.get(evt.AsyncApexJobId);
      String ApexclassName = jobDetails.ApexClass.Name;
      if (ApexclassName == 'BatchClassForDemo') {
        for (String item : evt.JobScope.Split(',')) {
          Task taskitem = new Task();
          taskItem.WhatId = (Id) item;
          taskitem.subject = evt.ExceptionType; //The Apex exception type name. Internal platform errors are represented as the System.UnexpectedException type.
          taskItem.Description = 'Error Logged By BatchClassForDemo';

          taskList.add(taskItem);
        }
      }
    }
    try {
      insert taskList;
    }catch(Exception ex){
        System.debug('Exception While Creating the task ' + ex.getMessage());
    }
  }
}