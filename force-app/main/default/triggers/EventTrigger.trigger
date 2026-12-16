trigger EventTrigger on Message_Event__e (after insert) 
{
    for(Message_Event__e ev : Trigger.New)
    {
        List<Messaging.SingleEmailMessage> mails = new List<Messaging.SingleEmailMessage>();
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        List<String> sendTo = new List<String>();
        sendTo.add('abhishek.kasera@ksolves.com');
        sendTo.add('abhishek6966@gmail.com');
        mail.setToAddresses(sendTo);
        mail.setSubject('Test Email');
        String body = ev.Description__c;
        mail.setHtmlBody(body);
        mails.add(mail);
        Messaging.sendEmail(mails);
    }

}