public class FutureTaskCreator {
	
    @future(callout=true)
    public static void createTask(string recId){
        Task tsk = new Task();
        tsk.Subject = 'Creating From Future the task that is Associated with Account';
        tsk.WhatId = recId;
        insert tsk;
    }
}