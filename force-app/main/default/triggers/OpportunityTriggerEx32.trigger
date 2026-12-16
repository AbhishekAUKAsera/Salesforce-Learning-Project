//If Opportunity is closed then only System Admin should be able to delete..
trigger OpportunityTriggerEx32 on Opportunity (before Delete) {
    if(Trigger.isBefore && Trigger.isDelete){
        Profile p = [Select id from Profile where Name = 'System Administrator'];
        for(Opportunity opp : Trigger.old){
            if(opp.StageName == 'Closed Won' || opp.StageName == 'Closed Lost'){
                if(userInfo.getProfileId() != p.Id){
                    opp.AddError('Only System Administrators can delete the Closed Opportunity coming From OpportunityTriggerex32');
                }
            }
        }
    }
}