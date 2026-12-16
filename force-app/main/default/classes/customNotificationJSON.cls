//Class to create CustomNotification JSON payload
//This class contains the same field as present in developer documentation..
//it is linked with OpportunityCustomNotificationTrigger and CustomNotificationsHelper
public class customNotificationJSON{
    public cls_inputs[] inputs;
    public class cls_inputs {
        public String customNotifTypeId;
        public String[] recipientIds;
        public String title;
        public String body;
        public String targetId; 
        public String senderId; 
    }
}