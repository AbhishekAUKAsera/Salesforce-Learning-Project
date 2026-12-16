trigger HiringManagerSharingTrigger on Hiring_Manager__c (After Insert, After Update) {
    if(Trigger.isAfter && Trigger.isInsert){
        List<Hiring_Manager__Share> lstHrsToShare = new List<Hiring_Manager__Share>();
        for(Hiring_Manager__c hr : Trigger.New){
            if(hr.share_record_to__c != null){
                Hiring_Manager__Share hrShare = new Hiring_Manager__Share();
                hrShare.ParentId = hr.Id;
                hrShare.UserOrGroupId = hr.Share_Record_To__c;
                hrShare.AccessLevel = 'EDIT';
                hrShare.RowCause = Schema.Hiring_Manager__Share.RowCause.Manual;
                
                lstHrsToShare.add(hrShare);
            }
        }
        if(!lstHrsToShare.isEmpty()){
            insert lstHrsToShare;
        }
    }
    
    if(Trigger.isAfter && Trigger.isUpdate){
        Set<Id> removeAccessTo = new Set<Id>();
        List<Hiring_Manager__Share> grantAccessTo = new List<Hiring_Manager__Share>();
        for(Hiring_Manager__c hr : Trigger.new){
            if(hr.Share_Record_To__c != null && (Trigger.oldMap.get(hr.Id).Share_Record_To__c != Trigger.NewMap.get(hr.Id).Share_Record_To__c)){
                
                removeAccessTo.Add(Trigger.oldMap.get(hr.Id).Share_Record_To__c);
                
                Hiring_Manager__Share hrShare = new Hiring_Manager__Share();
                hrShare.ParentId = hr.Id;
                hrShare.UserOrGroupId = hr.Share_Record_To__c;
                hrShare.AccessLevel = 'EDIT';
                hrShare.RowCause = Schema.Hiring_Manager__Share.RowCause.Manual;
                
                grantAccessTo.add(hrShare);
            }
        }
        if(!removeAccessTo.isEmpty()){
            Delete[SELECT Id, UserorGroupId FROM Hiring_Manager__Share Where UserorGroupId IN : removeAccessTo AND
                  ParentId IN : Trigger.NewMap.KeySet()];
        }
        if(!grantAccessTo.isEmpty()){
            insert grantAccessTo;
        }
    }

}