trigger ClosedOpportunityTrigger on Opportunity (after insert, after update) {
    List<Task> taskList = new List<Task>();
    if(Trigger.isAfter && Trigger.isUpdate){
        for(Opportunity opp : Trigger.New){
            if(opp.StageName == 'Closed won'){
                task t = new Task();
                t.subject = 'follow up task';
                t.WhatId = opp.Id;
                
                taskList.add(t);
            }
        }
    }
    insert taskList;

}