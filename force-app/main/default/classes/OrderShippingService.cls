public class OrderShippingService 
{
    Public Set<String> shippedOrderNumSet {get;set;}
    Public OrderShippingService(Set<String> pShippedOrderNumSet)
    {
        this.shippedOrderNumSet = new Set<String>();
        this.shippedOrderNumSet = pShippedOrderNumSet;           
    }
    Public void updateOrderStatus()
    {
        List<task> tasklist = new List<Task>();
        List<Order__c> orderList = new List<Order__c>([Select id, Name, Status__c from Order__c where name IN : shippedOrderNumSet]);
        if(!orderList.isEmpty())
        {
            User loggedInUser = [Select Id, Name from User where UserName = 'abhishek@ksolves.com' Limit 1];
            
            for(Order__c OrderRec : orderList)
            {
                //Update Order status
                OrderRec.Status__c = 'Shipped';
                tasklist.add(new Task(Priority='Medium', Status='New', Subject='Follow up for shipped Order # '+ OrderRec.Name, 
                                      OwnerId=loggedInUser.Id, whatId = OrderRec.Id));
            }
            update orderList;
            insert tasklist;
        }
    }
}