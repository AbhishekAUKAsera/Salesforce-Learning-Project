public class LeadHandler {
    public static void AfterUpdate(List<Lead> lstLeads){
        LeadStatus Lstatus = [SELECT Id, MasterLabel, IsConverted FROM LeadStatus WHERE IsConverted=true LIMIT 1];
        //List to hold the Lead Records to Convert
        List<Database.LeadConvert> lstleadsToConvert = new List<Database.LeadConvert>();
        for(Lead ld :lstLeads){
            if(ld.Status == 'Closed-Converted' && ld.IsConverted == false){
                Database.LeadConvert lConvert = new Database.LeadConvert();
                lConvert.setLeadId(ld.Id);
                lConvert.SetSendNotificationEmail(true);
                lConvert.SetDoNotCreateOpportunity(False);
                lConvert.SetConvertedStatus(Lstatus.MasterLabel);
                
                lstleadsToConvert.add(lConvert);
            }
        }
        if(!lstleadsToConvert.isEmpty()){
            Database.LeadConvertResult [] Results = Database.ConvertLead(lstleadsToConvert);
        }
    }
}