trigger OpportunityTrigger on Opportunity (before insert, before Update) {
    OpportunityTriggerDispatcher.Dispatch(Trigger.operationType);
}