Trigger ContactTrigger on Contact(After Insert, After Update, After Delete, After Undelete)
{ 
    ContactTriggerDispatcher.Dispatch(Trigger.operationType);
}