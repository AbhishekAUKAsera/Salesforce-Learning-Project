public class ApexHoursFlowSeriesCase {
  //If the Case is created Where Origin is Email and Contact is not Null then send email to related contact also save that email as activity  
    @InvocableMethod(label='Send Email to Contact' description='Send Email to Contact' category='Case')
    Public static void SendEmailToContact(List<Requests> requestList)
    {
        /*
        String contactId = requestList.get(0).contactIds;
        String CaseNumber = requestList.get(0).CaseNumber;
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        //In toAddresses we can pass the Id as Well.
        message.toaddresses   = new String [] {contactId};
        message.subject       = 'Your Case has been Received.. ' + CaseNumber;
        message.plaintextbody = 'Your Case has been Received..';
        message.setSaveAsActivity(True); //if you want to save your email as an Activity..
        Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage> {message};
        Messaging.SendEmailResult [] results = Messaging.sendEmail(messages);
        if(results[0].Success) 
        {
            System.debug('The email was sent Successfully');
        }
        else
        {
            System.debug('the email failed to send..: ' + results[0].errors[0].message);
        }*/

        List<Messaging.SingleEmailMessage> messages = new List<Messaging.SingleEmailMessage>();

        for (Requests req : requestList) {
            if (String.isBlank(req.contactIds)) continue;

            Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
            message.setTargetObjectId(req.contactIds); // Contact Id (Salesforce resolves email)
            message.setWhatId(req.caseIds);             // logs activity against the Case
            message.setSaveAsActivity(true);
            message.setSubject('Your Case has been Received.. ' + req.caseNumber);
            message.setPlainTextBody('Your Case has been Received..');
            messages.add(message);
        }

        if (!messages.isEmpty()) {
            Messaging.SendEmailResult[] results = Messaging.sendEmail(messages, false);
            for (Messaging.SendEmailResult r : results) {
                if (!r.isSuccess()) {
                    System.debug('Email failed: ' + r.getErrors()[0].getMessage());
                }
            }
        }
    }
    
    Public class Requests
    {
        @InvocableVariable(label='Record Id' description='The Id of the Case Record' required=True)
        Public String caseIds;
        @InvocableVariable(label='Contact Record Id' description='The Id of the Contact Record' required=True)
        Public String contactIds;
        @InvocableVariable(label='Case Number' description='The Case Number' required=True)
        Public String CaseNumber;
    }
    
}