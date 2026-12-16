trigger OrderShippingNotificationTrigger on Order_Shipping_Notification__e (after insert) 
{
    Private set<string> shippedOrderNumSet = new Set<String>();
    
    for(Order_Shipping_Notification__e orderEvent : Trigger.New)
    {
        if(orderEvent.Status__c == 2)
        {
            shippedOrderNumSet.add(orderEvent.Order_Number__c);
        }
    }
    if(!shippedOrderNumSet.isEmpty())
    {
        new OrderShippingService(shippedOrderNumSet).updateOrderStatus();
    }

}