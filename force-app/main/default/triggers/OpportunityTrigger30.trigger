trigger OpportunityTrigger30 on Opportunity (before update) {
    if(Trigger.isBefore && Trigger.isUpdate){
        for(Opportunity opp : Trigger.new){
            if(opp.stagename=='closed lost' && opp.StageName != Trigger.oldMap.get(opp.Id).stageName && opp.Closed_Lost_Reason_custom__c == null){
                opp.AddError('Please Populate closed Lost Reason coming from OpportunityTrigger30');
            }
        }
    }
}