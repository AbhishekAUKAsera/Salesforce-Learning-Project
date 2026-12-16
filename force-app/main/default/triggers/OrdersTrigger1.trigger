//Sample trigger to publish platform events for orders marked as Ready to Ship
trigger OrdersTrigger1 on Order__c (after insert, after update) 
{
    if(Trigger.isAfter){
        if(Trigger.isInsert || Trigger.isUpdate)
        {
            new OrderTriggerHandler().onAfterUpdate(Trigger.new);
        }
    }
    

}