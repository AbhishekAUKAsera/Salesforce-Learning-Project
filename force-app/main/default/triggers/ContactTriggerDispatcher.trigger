trigger ContactTriggerDispatcher on Contact (before insert, after Insert, before Update, After Update, before Delete, After Delete, After Undelete){
    triggerDispatcher.run(new ContactTriggerHandler(), Trigger.OperationType);
}