trigger AccountTrigger on Account (before insert, before update, after Insert, after update, before delete, after delete, after undelete) 
{
    AccountTriggerDispatcher.Dispatch(Trigger.operationType);
}