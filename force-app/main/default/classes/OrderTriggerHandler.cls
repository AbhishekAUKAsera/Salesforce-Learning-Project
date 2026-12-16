public with sharing class OrderTriggerHandler 
{
    Private Static Final String READY_TO_SHIP = 'ready to ship';
    private List<Order_Shipping_Notification__e> orderEventList;
    
    Public void onAfterUpdate(List<Order__c> pNewOrders){
        orderEventList = new List<Order_Shipping_Notification__e>();
        for(Order__c neworder : pNewOrders)
        {
            if(neworder.Status__c.equalsIgnoreCase(READY_TO_SHIP))
            {
                orderEventList.add(new Order_Shipping_Notification__e(Order_Number__c = neworder.name, 	Status__c = 1));
                System.debug('orderEventList :' + orderEventList);
            }   
        }
        if(!orderEventList.isEmpty())
        {
            //Publish the event
            List<Database.SaveResult> eventPubResultList = EventBus.publish(orderEventList);
            //check publish event status..
            for(Database.SaveResult eventPubResult : eventPubResultList)
            {
                if(eventPubResult.isSuccess())
                {
                    System.debug('***Events Published successfully -> ' + eventPubResult);
                }
                else
                {
                    For(Database.error puberror : eventPubResult.getErrors())
                    {
                        System.debug('***Event Published Failed*** ' + puberror.getStatusCode() + '- ' + puberror.getMessage());
                    }
                }
            }
        }
        
    }

}