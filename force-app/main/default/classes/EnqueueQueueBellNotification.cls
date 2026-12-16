public class EnqueueQueueBellNotification {
    public void notifyUser(){
        String title = 'Forceblogs Custom Notification';
        String message = 'Yay! you just learned from forceblogs.com';
        System.enqueueJob(new QueueBellNotification(message,title));
    }
}