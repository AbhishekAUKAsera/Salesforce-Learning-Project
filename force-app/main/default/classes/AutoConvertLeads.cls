public class AutoConvertLeads 
{
    @InvocableMethod(label='Custom Lead Convert' description ='Apex class converts the Leads based on the Ids sent from Flow' category='Lead')
    Public Static List<list<String>> LeadConvert(List<List<String>> leadIds)
    {
        LeadStatus ConvertedLeadStatus = [Select id, MasterLabel from LeadStatus where IsConverted=true Limit 1];
        List<Database.LeadConvert> leadsToConvert = new List<Database.LeadConvert>();
        List<String> leadIdsToConvert = leadIds.get(0);
        Map<Id, Lead> leadById = new Map<Id, Lead>([Select Id, OwnerId from Lead where Id in :leadIdsToConvert]);
        //Loop with the Records Ids and Prepare to Convert Leads
        //List<List<String>> ~= List<String>
        //List<String> ~= String
        for(String CurrentLead : leadIdsToConvert)
        {
            Database.LeadConvert leadConvert = new Database.LeadConvert();
            leadConvert.setLeadId(CurrentLead);
            leadConvert.setConvertedStatus(ConvertedLeadStatus.MasterLabel);
            leadConvert.setDoNotCreateOpportunity(TRUE);//Remove this line if you want to create an Opportunity..
            //Converted Account/Contact can only be owned by a User.
            //Queue-owned leads (OwnerId 00G...) have no valid owner, so assign the running user.
            Lead lead = leadById.get((Id)CurrentLead);
            if(lead == null || lead.OwnerId == null || !String.valueOf(lead.OwnerId).startsWith('005'))
            {
                leadConvert.setOwnerId(UserInfo.getUserId());
            }

            leadsToConvert.add(leadConvert);
        }
        if(!leadsToConvert.isEmpty())
        {
            //allOrNothing=false: one bad lead should not fail the whole bulk conversion.
            List<Database.LeadConvertResult> leadConvertResult = Database.convertLead(leadsToConvert, false);
            for(Database.LeadConvertResult result : leadConvertResult)
            {
                if(!result.isSuccess())
                {
                    System.debug(LoggingLevel.ERROR, 'Lead ' + result.getLeadId() + ' conversion failed: ' + result.getErrors());
                }
            }
        }
        return leadIds;
    }

}