public class AutoConvertLeads 
{
    @InvocableMethod(label='Custom Lead Convert' description ='Apex class converts the Leads based on the Ids sent from Flow' category='Lead')
    Public Static List<list<String>> LeadConvert(List<List<String>> leadIds)
    {
        LeadStatus ConvertedLeadStatus = [Select id, MasterLabel from LeadStatus where IsConverted=true Limit 1];
        List<Database.LeadConvert> leadsToConvert = new List<Database.LeadConvert>();
        List<String> leadIdsToConvert = leadIds.get(0);
        //Loop with the Records Ids and Prepare to Convert Leads
        //List<List<String>> ~= List<String>
        //List<String> ~= String
        for(String CurrentLead : leadIdsToConvert)
        {
            Database.LeadConvert leadConvert = new Database.LeadConvert();
            leadConvert.setLeadId(CurrentLead);
            leadConvert.setConvertedStatus(ConvertedLeadStatus.MasterLabel);
            leadConvert.setDoNotCreateOpportunity(TRUE);//Remove this line if you want to create an Opportunity.. 
            
            leadsToConvert.add(leadConvert);
        }
        if(!leadsToConvert.isEmpty())
        {
            List<Database.LeadConvertResult> leadConvertResult = Database.ConvertLead(leadsToConvert);
        }
        return leadIds;
    }

}