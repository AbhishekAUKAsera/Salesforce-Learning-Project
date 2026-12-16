//According to this whenever new account is created follow up task is created.
//You are spot on — this is a classic Change Data Capture (CDC) trigger in Salesforce. It successfully listens for AccountChangeEvent messages and fires whenever a new Account is created.However, there is a small structural catch in the original code that will cause issues during bulk data operations, and a missed opportunity to actually link the Task to the Account in the Salesforce UI.
trigger AccountChangeTrigger on AccountChangeEvent (after insert) {
    List<Task> tasks = new List<Task>();
    //Iterate Through Each event Message.
    for(AccountChangeEvent event : Trigger.New){
        //Get some event header Files..
        EventBus.ChangeEventHeader header = event.ChangeEventHeader;
        System.debug('Received Change event for ' + header.entityname + 'for the ' + header.changeType + ' operation.');
        //For Updat Operations, we can get a List of Change Fields
        if((header.changetype == 'CREATE')){
            //CREATE A FOLLOW UP TASK
            Task tk = new Task();
            tk.subject = 'Follow up on newly Created Account: ' + header.recordids;
            tk.OwnerId = header.commituser;
            
            tasks.add(tk);    
        } 
    }
    if(tasks.size() > 0){
        insert tasks;
    }
}