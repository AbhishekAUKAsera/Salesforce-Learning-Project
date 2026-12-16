trigger OpportunityTrigger29 on Opportunity (before insert) {
    if(Trigger.isBefore && Trigger.isInsert){
        for(Opportunity opp : Trigger.New){
            if(opp.Amount == null){
                opp.AddError('Opportunity Amount Cannot be null, Please Enter the Amount');
            }
        }
    }
}