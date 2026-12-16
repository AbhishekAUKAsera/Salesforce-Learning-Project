trigger OpportunityTriggerEx12 on Opportunity (before insert) {
    if(Trigger.isbefore && Trigger.isInsert){
        for(Opportunity opp : Trigger.new){
            if(opp.Amount != null && opp.Amount > 100000){
                opp.Description = 'Hot Opportunity';
            }
        }
    }
}