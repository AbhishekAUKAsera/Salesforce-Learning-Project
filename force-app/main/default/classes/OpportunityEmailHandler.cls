global class OpportunityEmailHandler implements Messaging.InboundEmailHandler {
    global Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email, Messaging.InboundEnvelope envelope){
        
        Messaging.InboundEmailResult result = new Messaging.InboundEmailResult();
        
        try{
            String subject = email.subject;
            String opportunityId = subject.substringBetween('[', ']');
            //Find Opportunity
            Opportunity opp = [SELECT Id, StageName FROM Opportunity WHERE Id =:opportunityId LIMIT 1];
            if(opp != null){
                String emailBody = email.plainTextBody.toLowerCase();
                if(emailBody.contains('approved')){
                    opp.StageName = 'Closed Won';
                    update opp;
                }else if(emailBody.contains('rejected')){
                    opp.StageName = 'Closed Lost';
                    update opp;
                }
            }
        }
        catch(Exception e){
            System.debug('Error Processing the Email ' + e.getMessage());  
        }
        return result; 
    }
}