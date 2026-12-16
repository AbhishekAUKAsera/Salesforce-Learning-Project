trigger AutoLeadConversion on Lead (After Update) {
    if(Trigger.isAfter && Trigger.isUpdate){
       /* LeadStatus lStatus = [SELECT Id, MasterLabel, IsConverted FROM LeadStatus WHERE IsConverted=true LIMIT 1];
        List<Database.LeadConvert> lstLeadsToConvert = new List<Database.LeadConvert>();
        for(Lead Ld : Trigger.New){
            if(Ld.Status == 'Closed-Converted' && Ld.IsConverted == False){
                Database.LeadConvert lConvert = new Database.LeadConvert();
                lConvert.SetLeadId(Ld.Id);
                lConvert.SetSendNotificationEmail(True); 
                lConvert.SetDoNotCreateOpportunity(False);
                lConvert.SetConvertedStatus(lStatus.MasterLabel);
                
                lstLeadsToConvert.add(lConvert);
            }
        }
        if(!lstLeadsToConvert.isEmpty()){
            Database.LeadConvertResult[] results = Database.ConvertLead(lstLeadsToConvert);
            for(Database.LeadConvertResult res : results){
                if(!res.isSuccess()){
                    for(Database.Error err : res.getErrors()){
                        System.debug('Conversion Error: ' + err.getMessage());
                    }
                }
            }
        }
*/
        LeadHandler.AfterUpdate(Trigger.New);
    }
}