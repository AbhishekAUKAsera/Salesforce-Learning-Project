public with Sharing class PushController {
    public string userId {get; set;}
    public String message {get; set;}
    
    public void push(){
        //Salesforce functionality to send Notification
        Messaging.PushNotification msg = new Messaging.PushNotification();
        Map<String, Object> payload = Messaging.PushNotificationPayload.apple(message, '', null, null);
        msg.setPayload(payload);
        
        String userId = userId;
        Set<String> Users = new Set<string>(); //To send the Same Message to Multiple Users.
        users.add(userId);
        
        msg.send('push_Demo', users);
        
    }
}