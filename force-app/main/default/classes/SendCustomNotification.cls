public class SendCustomNotification {
    @AuraEnabled
    public static void sendNotification(){
        
        Messaging.CustomNotification customNotificationObj = new Messaging.CustomNotification();
        
        Id userId = Userinfo.getUserId();
        
        customNotificationObj.setBody('Please check the case details');
        
        customNotificationObj.setTitle('Case got escalated !!');
        
        CustomNotificationType type = [SELECT Id FROM CustomNotificationType WHERE DeveloperName = 'PushNotification'];
        
        customNotificationObj.setNotificationTypeId(type.id);
        
        customNotificationObj.setSenderId(userId);
        
        customNotificationObj.setTargetId('5005g00000cwNj9AAE');
        
        customNotificationObj.send(new Set<String> {userId});
    }
    
}