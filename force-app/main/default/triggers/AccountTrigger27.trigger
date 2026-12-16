trigger AccountTrigger27 on Account (after update) {
    List<Opportunity> lstOpportunity = new List<Opportunity>();
    if(Trigger.isAfter && Trigger.isUpdate){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : Trigger.new){
            if(acc.Active__c=='No' && acc.Active__c != Trigger.oldMap.get(acc.Id).Active__c){
                accIds.add(acc.Id);
            }
        }
        for(Account accl : [Select id, Active__c,(Select id, StageName From Opportunities) from Account where id in : accIds]){
            if(Accl.Opportunities != null){
                for(Opportunity opp : Accl.Opportunities){
                    if(opp.stageName != 'Closed Won' && opp.stageName != 'Closed Lost'){
                        opp.stageName = 'Closed Lost';
                        lstOpportunity.add(opp);
                    }
                }
            }
        }
        if(!lstOpportunity.isEmpty()){
             update lstOpportunity;   
        }
    }
}