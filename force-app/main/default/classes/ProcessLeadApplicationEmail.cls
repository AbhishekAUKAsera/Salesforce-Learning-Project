global class ProcessLeadApplicationEmail implements Messaging.InboundEmailHandler{
    
    global Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email, Messaging.InboundEnvelope	 envelope){
        Messaging.InboundEmailResult result = new Messaging.InboundEmailResult();
        Lead led = new Lead();
        led.FirstName = email.fromName.substring(0, email.fromName.indexOf(' '));
        led.LastName = email.fromName.substring(email.fromname.indexOf(' '));
        led.Company = led.FirstName + ' ' + led.LastName;
        led.Email = envelope.fromAddress;
        
        insert led;
        
        System.debug('===>created Lead ===> ' + led.Id);
        
        if(email.binaryAttachments != null && email.binaryAttachments.size() > 0){
            for(integer i = 0; i<email.binaryAttachments.size(); i++){
                Attachment attach = new Attachment();
                attach.ParentId = led.Id;
                attach.name = email.binaryAttachments[i].filename;
                attach.body = email.binaryAttachments[i].body;
                insert attach;
            }
        }
        return result;
        
    }
}