trigger case_au on Case (after update) 
{
    Message_Event__e ev1 = new Message_Event__e();
    ev1.Description__c = 'Message 1';
    EventBus.publish(ev1);
    
    Message_Event__e ev2 = new Message_Event__e();
    ev2.Description__c = 'Message 2';
    EventBus.publish(ev2);
}